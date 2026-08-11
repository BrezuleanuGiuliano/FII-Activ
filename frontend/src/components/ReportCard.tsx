export function ReportCard({ title, value, detail }: { title: string; value: string | number; detail?: string }) {
  return (
    <article className="card report-card">
      <span>{title}</span>
      <strong>{value}</strong>
      {detail && <p className="muted">{detail}</p>}
    </article>
  );
}
