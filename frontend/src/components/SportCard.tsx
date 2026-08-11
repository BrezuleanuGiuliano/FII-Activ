import type { SportRecommendationDto } from '../api/types';

export function SportCard({ recommendation, onGenerate }: { recommendation: SportRecommendationDto; onGenerate: () => void }) {
  const score = Number(recommendation.compatibilityScore);
  return (
    <article className="card sport-card">
      <div className="card-header">
        <span className="rank">#{recommendation.rankPosition}</span>
        <span className="score-pill">{score.toFixed(0)}/100</span>
      </div>
      <h3>{recommendation.sportName}</h3>
      <div className="score-bar" aria-label={`Scor ${score} din 100`}><span style={{ width: `${Math.min(100, score)}%` }} /></div>
      <p>{recommendation.description}</p>
      <p className="muted">{recommendation.explanation}</p>
      <div className="badge-row">
        <span className="badge electric">Recomandat</span>
        <span className="badge">Rank {recommendation.rankPosition}</span>
      </div>
      <button onClick={onGenerate}>Genereaza pachet</button>
    </article>
  );
}
