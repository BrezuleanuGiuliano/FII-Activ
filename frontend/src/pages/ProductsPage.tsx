import { useMemo, useState } from 'react';
import { useQuery } from '@tanstack/react-query';
import { getProducts } from '../api/productApi';
import { ProductCard } from '../components/ProductCard';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';
import { CategoryShowcase } from '../components/CategoryShowcase';

export function ProductsPage() {
  const [filter, setFilter] = useState('');
  const query = useQuery({ queryKey: ['products'], queryFn: getProducts });
  const filtered = useMemo(() => {
    const term = filter.toLowerCase();
    return query.data?.filter((p) => [p.name, p.brand, p.categoryName, p.levelTarget].some((value) => value.toLowerCase().includes(term))) ?? [];
  }, [filter, query.data]);

  if (query.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">E-shop sportiv</p>
        <h1>Produse</h1>
        <p>Catalogul real de echipamente folosit si de generarea automata a pachetelor.</p>
      </section>
      <CategoryShowcase />
      <input className="search-input" placeholder="Filtreaza dupa nume, categorie, nivel..." value={filter} onChange={(e) => setFilter(e.target.value)} />
      <div className="card-grid">{filtered.map((product) => <ProductCard key={product.productId} product={product} />)}</div>
    </main>
  );
}
