import type { QuestionDto } from '../api/types';

export function QuestionCard({ question, value, onChange }: { question: QuestionDto; value?: number; onChange: (optionId: number) => void }) {
  return (
    <fieldset className="question-card">
      <div className="question-heading">
        <span className="question-number">{question.displayOrder}</span>
        <span className="question-title">{question.questionText}</span>
      </div>
      <div className="option-grid">
        {question.options.map((option) => (
          <label key={option.optionId} className={value === option.optionId ? 'option selected' : 'option'}>
            <input
              type="radio"
              name={`question-${question.questionId}`}
              checked={value === option.optionId}
              onChange={() => onChange(option.optionId)}
            />
            <span>{option.optionLabel}</span>
          </label>
        ))}
      </div>
    </fieldset>
  );
}
