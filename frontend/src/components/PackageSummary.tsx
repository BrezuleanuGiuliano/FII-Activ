import type { EquipmentPackageDto } from '../api/types';
import { getProductImage, handleProductImageError } from '../utils/productImages';

export function PackageSummary({ pack }: { pack: EquipmentPackageDto }) {
  const heroItem = pack.items[0];

  return (
    <section className="card package-summary">
      <div>
        <span className="eyebrow">Pachet #{pack.packageId}</span>
        <h2>{pack.sportName}</h2>
        <p className="muted">Echipament generat automat pentru nivelul si bugetul tau.</p>
      </div>
      {heroItem && (
        <div className="package-visual">
          <img
            src={getProductImage(heroItem)}
            alt={heroItem.productName}
            onError={handleProductImageError}
          />
        </div>
      )}
      <div className="metric-row">
        <span>Nivel <strong>{pack.userLevel}</strong></span>
        <span>Total <strong>{Number(pack.totalPrice).toFixed(2)} RON</strong></span>
        <span>Buget fit <strong>{Number(pack.budgetFitScore).toFixed(0)}%</strong></span>
      </div>
    </section>
  );
}
