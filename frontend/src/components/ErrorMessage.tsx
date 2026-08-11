import { errorMessage } from '../api/http';

export function ErrorMessage({ error }: { error: unknown }) {
  return <div className="error-box">{errorMessage(error)}</div>;
}
