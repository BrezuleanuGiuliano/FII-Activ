import { useMutation, useQuery } from '@tanstack/react-query';
import { useNavigate, useParams } from 'react-router-dom';
import { getRecommendations } from '../api/recommendationApi';
import { generatePackage } from '../api/packageApi';
import { SportCard } from '../components/SportCard';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';

export function RecommendationsPage() {
  const navigate = useNavigate();
  const questionnaireId = Number(useParams().questionnaireId);
  const query = useQuery({ queryKey: ['recommendations', questionnaireId], queryFn: () => getRecommendations(questionnaireId), enabled: Number.isFinite(questionnaireId) });
  const mutation = useMutation({
    mutationFn: (sportId: number) => generatePackage({ questionnaireId, sportId }),
    onSuccess: (pack) => navigate(`/package/${pack.packageId}`)
  });

  if (query.isLoading) return <LoadingState />;
  if (query.error) return <ErrorMessage error={query.error} />;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Top sporturi</p>
        <h1>Recomandari</h1>
        <p>Scorurile sunt generate in PostgreSQL pe baza raspunsurilor din chestionar.</p>
      </section>
      {mutation.isError && <ErrorMessage error={mutation.error} />}
      {!query.data?.length && <div className="state-box">Nu exista recomandari generate.</div>}
      <div className="card-grid">
        {query.data?.map((recommendation) => (
          <SportCard key={recommendation.recommendationId} recommendation={recommendation} onGenerate={() => mutation.mutate(recommendation.sportId)} />
        ))}
      </div>
    </main>
  );
}
