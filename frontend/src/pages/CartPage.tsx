import { useMemo, useState } from 'react';
import { useMutation } from '@tanstack/react-query';
import { Link, useNavigate } from 'react-router-dom';
import { placeOrderFromCart } from '../api/orderApi';
import { ErrorMessage } from '../components/ErrorMessage';
import { clearCart, getCartItems, removeFromCart, updateCartQuantity } from '../utils/cart';
import { getCurrentUserId, getCurrentUserRole } from '../utils/auth';

export function CartPage() {
  const navigate = useNavigate();
  const [items, setItems] = useState(getCartItems());
  const userId = getCurrentUserId();
  const role = getCurrentUserRole();
  const total = useMemo(() => items.reduce((sum, item) => sum + item.price * item.quantity, 0), [items]);
  const mutation = useMutation({
    mutationFn: () => placeOrderFromCart({ items: items.map((item) => ({ productId: item.productId, quantity: item.quantity })) }),
    onSuccess: () => {
      clearCart();
      navigate('/orders', { state: { orderPlaced: true } });
    }
  });

  function changeQuantity(productId: number, quantity: number) {
    updateCartQuantity(productId, quantity);
    setItems(getCartItems());
  }

  function remove(productId: number) {
    removeFromCart(productId);
    setItems(getCartItems());
  }

  const canOrder = !!userId && role === 'USER' && items.length > 0;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">E-shop</p>
        <h1>Cosul meu</h1>
        <p>Produsele adaugate din catalog. Stocul este verificat in PostgreSQL la plasarea comenzii.</p>
      </section>

      {!userId && <div className="error-box">Trebuie sa fii autentificat pentru a plasa comanda. <Link to="/login">Mergi la login</Link></div>}
      {userId && role === 'ADMIN' && <div className="error-box">Conturile ADMIN nu pot plasa comenzi. Foloseste un cont USER.</div>}
      {!items.length && <div className="state-box">Cosul este gol. <Link to="/products">Vezi produsele</Link></div>}

      {!!items.length && (
        <section className="cart-layout">
          <div className="stack">
            {items.map((item) => (
              <article className="card cart-item" key={item.productId}>
                <div>
                  <span className="badge">{item.categoryName}</span>
                  <h3>{item.name}</h3>
                  <p className="muted">{item.brand}</p>
                </div>
                <strong>{item.price.toFixed(2)} RON</strong>
                <label>
                  Cantitate
                  <input
                    type="number"
                    min={1}
                    value={item.quantity}
                    onChange={(event) => changeQuantity(item.productId, Number(event.target.value))}
                  />
                </label>
                <strong>{(item.price * item.quantity).toFixed(2)} RON</strong>
                <button className="secondary" onClick={() => remove(item.productId)}>Scoate</button>
              </article>
            ))}
          </div>

          <aside className="card cart-summary">
            <h2>Sumar comanda</h2>
            <p>{items.length} produse distincte</p>
            <strong className="price">{total.toFixed(2)} RON</strong>
            {mutation.error && <ErrorMessage error={mutation.error} />}
            <button className="large-action" disabled={!canOrder || mutation.isPending} onClick={() => mutation.mutate()}>
              {mutation.isPending ? 'Se plaseaza...' : 'Plaseaza comanda'}
            </button>
          </aside>
        </section>
      )}
    </main>
  );
}
