import { useQuery } from '@tanstack/react-query';
import { Link, useLocation } from 'react-router-dom';
import { getMyOrders } from '../api/orderApi';
import { getCurrentUserId, getCurrentUserRole } from '../utils/auth';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';

export function OrdersPage() {
  const location = useLocation();
  const userId = getCurrentUserId();
  const role = getCurrentUserRole();
  const query = useQuery({ queryKey: ['orders'], queryFn: getMyOrders, enabled: !!userId && role === 'USER' });

  if (!userId) return <main className="page-shell"><div className="error-box">Autentifica-te pentru comenzi. <Link to="/login">Mergi la login</Link></div></main>;
  if (role === 'ADMIN') return <main className="page-shell"><div className="error-box">Conturile ADMIN nu au istoric de comenzi user. Foloseste un cont USER pentru comenzi.</div></main>;
  if (query.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Istoric</p>
        <h1>Comenzile mele</h1>
        <p>Comenzile create din pachetele generate automat.</p>
      </section>
      {(location.state as { orderPlaced?: boolean } | null)?.orderPlaced && <div className="success-box">Comanda a fost plasata cu succes.</div>}
      {!query.data?.length && <div className="state-box">Nu ai plasat nicio comanda inca.</div>}
      <div className="stack">
        {query.data?.map((order) => (
          <article className="card" key={order.orderId}>
            <div className="card-header"><h3>Comanda #{order.orderId}</h3><span className="badge ok">{order.status}</span></div>
            <p>Total: <strong>{Number(order.totalAmount).toFixed(2)} RON</strong> - {new Date(order.createdAt).toLocaleString()}</p>
            <ul className="item-list">
              {order.items.map((item) => <li key={item.orderItemId}>{item.productName} x {item.quantity} - {Number(item.unitPrice).toFixed(2)} RON</li>)}
            </ul>
          </article>
        ))}
      </div>
    </main>
  );
}
