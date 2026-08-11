import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { getAdminOrders, updateOrderStatus } from '../api/adminApi';
import { ErrorMessage } from '../components/ErrorMessage';
import { LoadingState } from '../components/LoadingState';

const statuses = ['CREATED', 'PAID', 'CANCELLED'];

export function AdminOrdersPage() {
  const queryClient = useQueryClient();
  const query = useQuery({ queryKey: ['admin-orders'], queryFn: getAdminOrders });
  const mutation = useMutation({
    mutationFn: ({ orderId, status }: { orderId: number; status: string }) => updateOrderStatus(orderId, status),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ['admin-orders'] })
  });

  if (query.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Admin</p>
        <h1>Comenzi</h1>
        <p>Urmareste comenzile create din pachetele generate si actualizeaza statusul pentru demo.</p>
      </section>

      {!query.data?.length && <div className="state-box">Nu exista comenzi inregistrate.</div>}

      <div className="admin-table-card">
        <table className="admin-table">
          <thead>
            <tr>
              <th>ID</th>
              <th>User</th>
              <th>Pachet</th>
              <th>Status</th>
              <th>Total</th>
              <th>Data</th>
              <th>Produse</th>
            </tr>
          </thead>
          <tbody>
            {query.data?.map((order) => (
              <tr key={order.orderId}>
                <td>#{order.orderId}</td>
                <td>#{order.userId}</td>
                <td>{order.packageId ? `#${order.packageId}` : '-'}</td>
                <td>
                  <select
                    className="compact-select"
                    value={order.status}
                    disabled={mutation.isPending}
                    onChange={(event) => mutation.mutate({ orderId: order.orderId, status: event.target.value })}
                  >
                    {statuses.map((status) => <option key={status} value={status}>{status}</option>)}
                  </select>
                </td>
                <td>{Number(order.totalAmount).toFixed(2)} RON</td>
                <td>{new Date(order.createdAt).toLocaleString()}</td>
                <td>
                  <ul className="compact-list">
                    {order.items.map((item) => (
                      <li key={item.orderItemId}>{item.productName} x {item.quantity}</li>
                    ))}
                  </ul>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      {mutation.error && <ErrorMessage error={mutation.error} />}
    </main>
  );
}
