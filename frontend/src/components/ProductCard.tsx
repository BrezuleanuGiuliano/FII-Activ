import type { ProductDto } from '../api/types';
import { getProductImage, handleProductImageError } from '../utils/productImages';
import { addToCart } from '../utils/cart';
import { getCurrentUserRole } from '../utils/auth';

export function ProductCard({ product }: { product: ProductDto }) {
  const role = getCurrentUserRole();
  const canAddToCart = product.active && role !== 'ADMIN';

  return (
    <article className="card product-card">
      <div className="product-visual">
        <img
          src={getProductImage(product)}
          alt={product.name}
          onError={handleProductImageError}
        />
      </div>
      <div className="card-header">
        <span>{product.categoryName}</span>
        <span className={product.active ? 'badge ok' : 'badge'}>{product.active ? 'Activ' : 'Inactiv'}</span>
      </div>
      <h3>{product.name}</h3>
      <p>{product.brand}</p>
      <p className="muted">{product.description}</p>
      <div className="card-footer">
        <strong className="price">{Number(product.price).toFixed(2)} RON</strong>
        <span className="badge electric">{product.levelTarget}</span>
      </div>
      <button
        className="secondary cart-button"
        disabled={!canAddToCart}
        onClick={() => addToCart(product)}
      >
        {role === 'ADMIN' ? 'Admin nu comanda' : 'Adauga in cos'}
      </button>
      <div className="product-energy-line" />
    </article>
  );
}
