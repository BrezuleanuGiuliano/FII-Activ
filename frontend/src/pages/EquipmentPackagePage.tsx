import { useMutation, useQuery } from '@tanstack/react-query';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { getPackage } from '../api/packageApi';
import { placeOrderFromPackage } from '../api/orderApi';
import { PackageSummary } from '../components/PackageSummary';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';
import { getProductImage, handleProductImageError } from '../utils/productImages';
import { getCurrentUserId, getCurrentUserRole } from '../utils/auth';

export function EquipmentPackagePage() {
  const navigate = useNavigate();
  const packageId = Number(useParams().packageId);
  const userId = getCurrentUserId();
  const role = getCurrentUserRole();
  const query = useQuery({ queryKey: ['package', packageId], queryFn: () => getPackage(packageId), enabled: Number.isFinite(packageId) });
  const mutation = useMutation({
    mutationFn: () => placeOrderFromPackage(packageId),
    onSuccess: () => navigate('/orders', { state: { orderPlaced: true } })
  });

  const canPlaceOrder = !!userId && role === 'USER';

  if (query.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;
  if (!query.data) return <main className="page-shell"><div className="state-box">Pachetul nu exista.</div></main>;

  return (
    <main className="page-shell">
      <PackageSummary pack={query.data} />
      {mutation.isError && <ErrorMessage error={mutation.error} />}
      <div className="package-items-grid">
        {query.data.items.map((item) => (
          <article className="card package-item-card" key={item.packageItemId}>
            <div className="package-item-visual">
              <img
                src={getProductImage(item)}
                alt={item.productName}
                onError={handleProductImageError}
              />
            </div>
            <div>
              <span className="badge">{item.categoryName}</span>
              <h3>{item.productName}</h3>
              <p className="muted">{item.mandatory ? 'Produs obligatoriu pentru sport' : 'Optional, incadrat in buget'}</p>
            </div>
            <strong>{item.quantity} x {Number(item.unitPrice).toFixed(2)} RON</strong>
          </article>
        ))}
      </div>
      {!userId && (
        <div className="error-box">
          Trebuie sa fii autentificat pentru a plasa comanda. <Link to="/login">Mergi la login</Link>
        </div>
      )}
      {userId && role === 'ADMIN' && (
        <div className="error-box">Conturile ADMIN nu pot plasa comenzi. Foloseste un cont USER.</div>
      )}
      <button className="large-action" onClick={() => mutation.mutate()} disabled={mutation.isPending || !canPlaceOrder}>
        {mutation.isPending ? 'Se plaseaza...' : 'Plaseaza comanda'}
      </button>
    </main>
  );
}
