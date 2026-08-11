import { useQuery } from '@tanstack/react-query';
import { Bar, BarChart, CartesianGrid, Legend, ResponsiveContainer, Tooltip, XAxis, YAxis } from 'recharts';
import { getBudgetVsOrderValue, getRecommendationConversion, getRevenueBySport, getStockAlerts, getTopSports, getUserLevelDistribution } from '../api/adminApi';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';
import { ReportCard } from '../components/ReportCard';

export function AdminReportsPage() {
  const top = useQuery({ queryKey: ['top-sports'], queryFn: getTopSports });
  const revenue = useQuery({ queryKey: ['revenue'], queryFn: getRevenueBySport });
  const levels = useQuery({ queryKey: ['levels'], queryFn: getUserLevelDistribution });
  const lowStock = useQuery({ queryKey: ['low-stock'], queryFn: getStockAlerts });
  const budget = useQuery({ queryKey: ['budget-order'], queryFn: getBudgetVsOrderValue });
  const conversion = useQuery({ queryKey: ['conversion'], queryFn: getRecommendationConversion });
  const anyLoading = [top, revenue, levels, lowStock, budget, conversion].some((q) => q.isLoading);
  const firstError = [top, revenue, levels, lowStock, budget, conversion].find((q) => q.error)?.error;

  if (anyLoading) return <LoadingState />;
  if (firstError) return <ErrorMessage error={firstError} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Admin analytics</p>
        <h1>Rapoarte performanta</h1>
        <p>Indicatori calculati din view-urile SQL pentru recomandari, venituri, stoc si conversie.</p>
      </section>
      <div className="report-grid">
        <ReportCard title="Sporturi recomandate" value={top.data?.length || 0} />
        <ReportCard title="Produse sub minim" value={lowStock.data?.length || 0} />
        <ReportCard title="Buget mediu" value={`${Number(budget.data?.averageDeclaredBudget || 0).toFixed(2)} RON`} />
        <ReportCard title="Valoare medie comanda" value={`${Number(budget.data?.averageOrderValue || 0).toFixed(2)} RON`} />
      </div>
      <section className="chart-panel">
        <h2>Venituri pe sport</h2>
        <ResponsiveContainer width="100%" height={280}>
          <BarChart data={revenue.data?.slice(0, 8)}><CartesianGrid strokeDasharray="3 3" /><XAxis dataKey="sportName" /><YAxis /><Tooltip /><Legend /><Bar dataKey="totalRevenue" fill="#2e6f57" /></BarChart>
        </ResponsiveContainer>
      </section>
      <section className="chart-panel">
        <h2>Distributie nivel</h2>
        <ResponsiveContainer width="100%" height={240}>
          <BarChart data={levels.data}><CartesianGrid strokeDasharray="3 3" /><XAxis dataKey="calculatedLevel" /><YAxis /><Tooltip /><Bar dataKey="userCount" fill="#4267ac" /></BarChart>
        </ResponsiveContainer>
      </section>
      <div className="table-card">
        <h2>Conversie recomandare - comanda</h2>
        <table><thead><tr><th>Sport</th><th>Recomandari</th><th>Pachete</th><th>Comenzi</th><th>Conversie</th></tr></thead>
          <tbody>{conversion.data?.map((row) => <tr key={row.sportId}><td>{row.sportName}</td><td>{row.recommendationCount}</td><td>{row.generatedPackageCount}</td><td>{row.orderCount}</td><td>{Number(row.conversionPercent).toFixed(2)}%</td></tr>)}</tbody>
        </table>
      </div>
    </main>
  );
}
