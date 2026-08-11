import { Dumbbell, Sparkles } from 'lucide-react';
import { getFeaturedCategories, handleProductImageError } from '../utils/productImages';

export function CategoryShowcase() {
  return (
    <section className="category-showcase">
      <div className="category-showcase-copy">
        <span className="eyebrow">Catalog vizual</span>
        <h2>Echipamente grupate pe stilul tau de antrenament</h2>
        <p>Imaginile sunt locale, organizate pe categorii reale din catalog si folosite fara requesturi externe.</p>
      </div>
      <div className="category-strip">
        {getFeaturedCategories().map((category) => (
          <article className="category-tile" key={category.slug}>
            <img src={category.image} alt={category.label} onError={handleProductImageError} />
            <span><Dumbbell size={16} /> {category.label}</span>
          </article>
        ))}
      </div>
      <div className="category-spark">
        <Sparkles size={18} />
      </div>
    </section>
  );
}
