import { useState } from 'react';
import { useMutation, useQuery } from '@tanstack/react-query';
import { useNavigate } from 'react-router-dom';
import { createQuestionnaire, getQuestions } from '../api/questionnaireApi';
import { generateRecommendations } from '../api/recommendationApi';
import { getCurrentUserId } from '../api/http';
import { QuestionCard } from '../components/QuestionCard';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';

export function QuestionnairePage() {
  const navigate = useNavigate();
  const userId = getCurrentUserId();
  const [answers, setAnswers] = useState<Record<number, number>>({});
  const [estimatedBudget, setEstimatedBudget] = useState(550);
  const questions = useQuery({ queryKey: ['questions'], queryFn: getQuestions });
  const mutation = useMutation({
    mutationFn: async () => {
      const questionnaire = await createQuestionnaire({
        estimatedBudget,
        answers: Object.entries(answers).map(([questionId, optionId]) => ({ questionId: Number(questionId), optionId }))
      });
      await generateRecommendations(questionnaire.questionnaireId);
      return questionnaire;
    },
    onSuccess: (questionnaire) => navigate(`/recommendations/${questionnaire.questionnaireId}`)
  });

  if (!userId) return <main className="page-shell"><div className="error-box">Autentifica-te pentru a completa chestionarul.</div></main>;
  if (questions.isLoading) return <LoadingState />;
  if (questions.error) return <ErrorMessage error={questions.error} />;

  const allAnswered = questions.data?.every((q) => answers[q.questionId]) ?? false;
  const answeredCount = Object.keys(answers).length;
  const totalCount = questions.data?.length || 0;
  const progress = totalCount ? Math.round((answeredCount / totalCount) * 100) : 0;

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Profil sportiv</p>
        <h1>Chestionar recomandari</h1>
        <p>Raspunde la intrebari si algoritmul din baza de date iti calculeaza sporturile potrivite.</p>
      </section>
      <form onSubmit={(e) => { e.preventDefault(); mutation.mutate(); }}>
        <section className="questionnaire-toolbar">
          <label className="budget-input">Buget echipament estimat
            <input type="number" min={0} value={estimatedBudget} onChange={(e) => setEstimatedBudget(Number(e.target.value))} />
          </label>
          <div className="question-progress">
            <span>{answeredCount} din {totalCount} raspunsuri</span>
            <div className="score-bar"><span style={{ width: `${progress}%` }} /></div>
          </div>
        </section>
        <div className="question-list">
          {questions.data?.map((question) => (
            <QuestionCard
              key={question.questionId}
              question={question}
              value={answers[question.questionId]}
              onChange={(optionId) => setAnswers({ ...answers, [question.questionId]: optionId })}
            />
          ))}
        </div>
        {mutation.isError && <ErrorMessage error={mutation.error} />}
        <button className="large-action" disabled={!allAnswered || mutation.isPending}>{mutation.isPending ? 'Se calculeaza...' : 'Genereaza recomandarile mele'}</button>
      </form>
    </main>
  );
}
