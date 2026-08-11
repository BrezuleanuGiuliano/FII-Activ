import { useEffect, useState } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { createProduct, getAdminProducts, updateProduct } from '../api/adminApi';
import { getProductCategories } from '../api/productApi';
import type { ProductCreateRequest, ProductDto } from '../api/types';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';
import { getProductImage, handleProductImageError } from '../utils/productImages';

const emptyForm: ProductCreateRequest = { categoryId: 0, name: '', brand: '', description: '', price: 0, levelTarget: 'ANY', active: true };

export function AdminProductsPage() {
  const queryClient = useQueryClient();
  const [form, setForm] = useState<ProductCreateRequest>(emptyForm);
  const [editingId, setEditingId] = useState<number | null>(null);
  const [successMessage, setSuccessMessage] = useState('');
  const query = useQuery({ queryKey: ['admin-products'], queryFn: getAdminProducts });
  const categoriesQuery = useQuery({ queryKey: ['product-categories'], queryFn: getProductCategories });
  const save = useMutation({
    mutationFn: () => editingId ? updateProduct(editingId, form) : createProduct(form),
    onSuccess: () => {
      setForm({ ...emptyForm, categoryId: categoriesQuery.data?.[0]?.categoryId ?? 0 });
      setEditingId(null);
      setSuccessMessage(editingId ? 'Produs actualizat.' : 'Produs adaugat cu inventar initial 0.');
      queryClient.invalidateQueries({ queryKey: ['admin-products'] });
    }
  });

  useEffect(() => {
    if (form.categoryId === 0 && categoriesQuery.data?.length) {
      setForm((current) => ({ ...current, categoryId: categoriesQuery.data[0].categoryId }));
    }
  }, [categoriesQuery.data, form.categoryId]);

  function edit(product: ProductDto) {
    setEditingId(product.productId);
    setSuccessMessage('');
    setForm({ categoryId: product.categoryId, name: product.name, brand: product.brand, description: product.description || '', price: product.price, levelTarget: product.levelTarget, active: product.active });
  }

  if (query.isLoading || categoriesQuery.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;
  if (categoriesQuery.error) return <ErrorMessage error={categoriesQuery.error} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Catalog</p>
        <h1>Admin produse</h1>
        <p>Gestioneaza produsele reale din PostgreSQL, fara date mock.</p>
      </section>
      <form className="form-card wide" onSubmit={(e) => { e.preventDefault(); save.mutate(); }}>
        <div className="form-grid two">
          <label>Categorie<select value={form.categoryId} onChange={(e) => setForm({ ...form, categoryId: Number(e.target.value) })} required>
            {categoriesQuery.data?.map((category) => <option key={category.categoryId} value={category.categoryId}>{category.name}</option>)}
          </select></label>
          <label>Nume<input value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} required /></label>
          <label>Brand<input value={form.brand} onChange={(e) => setForm({ ...form, brand: e.target.value })} required /></label>
          <label>Pret<input type="number" min={0} step="0.01" value={form.price} onChange={(e) => setForm({ ...form, price: Number(e.target.value) })} /></label>
          <label>Nivel<select value={form.levelTarget} onChange={(e) => setForm({ ...form, levelTarget: e.target.value })}><option>ANY</option><option>BEGINNER</option><option>INTERMEDIATE</option><option>ADVANCED</option></select></label>
          <label className="check-row"><input type="checkbox" checked={form.active} onChange={(e) => setForm({ ...form, active: e.target.checked })} /> Activ</label>
        </div>
        <label>Descriere<textarea value={form.description} onChange={(e) => setForm({ ...form, description: e.target.value })} /></label>
        {successMessage && <div className="success-box">{successMessage}</div>}
        {save.isError && <ErrorMessage error={save.error} />}
        <button>{editingId ? 'Actualizeaza produs' : 'Adauga produs'}</button>
        {editingId && <button type="button" className="secondary" onClick={() => { setEditingId(null); setForm({ ...emptyForm, categoryId: categoriesQuery.data?.[0]?.categoryId ?? 0 }); }}>Renunta la editare</button>}
      </form>
      <div className="table-card">
        <table><thead><tr><th>ID</th><th>Imagine</th><th>Produs</th><th>Categorie</th><th>Pret</th><th>Nivel</th><th></th></tr></thead>
          <tbody>{query.data?.map((p) => <tr key={p.productId}><td>{p.productId}</td><td><img className="admin-product-thumb" src={getProductImage(p)} alt={p.name} onError={handleProductImageError} /></td><td>{p.name}</td><td>{p.categoryName}</td><td>{Number(p.price).toFixed(2)}</td><td>{p.levelTarget}</td><td><button onClick={() => edit(p)}>Editeaza</button></td></tr>)}</tbody>
        </table>
      </div>
    </main>
  );
}
