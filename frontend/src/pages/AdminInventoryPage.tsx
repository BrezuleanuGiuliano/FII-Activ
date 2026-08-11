import { useState } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { getInventory, updateInventory } from '../api/adminApi';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';

export function AdminInventoryPage() {
  const queryClient = useQueryClient();
  const [edits, setEdits] = useState<Record<number, { quantity: number; minQuantity: number }>>({});
  const query = useQuery({ queryKey: ['inventory'], queryFn: getInventory });
  const mutation = useMutation({
    mutationFn: ({ productId, quantity, minQuantity }: { productId: number; quantity: number; minQuantity: number }) => updateInventory(productId, { quantity, minQuantity }),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ['inventory'] })
  });

  if (query.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Inventar</p>
        <h1>Admin stocuri</h1>
        <p>Actualizarea stocului declanseaza triggerele pentru alerte si audit operational.</p>
      </section>
      {mutation.isError && <ErrorMessage error={mutation.error} />}
      <div className="table-card">
        <table><thead><tr><th>Produs</th><th>Cantitate</th><th>Minim</th><th>Status</th><th></th></tr></thead>
          <tbody>{query.data?.map((item) => {
            const edit = edits[item.productId] || { quantity: item.quantity, minQuantity: item.minQuantity };
            return <tr key={item.inventoryId} className={edit.quantity < edit.minQuantity ? 'low-stock' : ''}>
              <td>{item.productName}</td>
              <td><input type="number" min={0} value={edit.quantity} onChange={(e) => setEdits({ ...edits, [item.productId]: { ...edit, quantity: Number(e.target.value) } })} /></td>
              <td><input type="number" min={0} value={edit.minQuantity} onChange={(e) => setEdits({ ...edits, [item.productId]: { ...edit, minQuantity: Number(e.target.value) } })} /></td>
              <td>{edit.quantity < edit.minQuantity ? 'Sub minim' : 'OK'}</td>
              <td><button onClick={() => mutation.mutate({ productId: item.productId, ...edit })}>Salveaza</button></td>
            </tr>;
          })}</tbody>
        </table>
      </div>
    </main>
  );
}
