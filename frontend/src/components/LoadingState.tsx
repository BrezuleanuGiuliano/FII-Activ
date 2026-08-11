export function LoadingState({ label = 'Se incarca datele...' }: { label?: string }) {
  return <div className="state-box">{label}</div>;
}
