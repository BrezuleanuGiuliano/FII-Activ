import { useState } from 'react';
import { useMutation } from '@tanstack/react-query';
import { Link, useNavigate } from 'react-router-dom';
import { register } from '../api/authApi';
import { ErrorMessage } from '../components/ErrorMessage';

export function RegisterPage() {
  const navigate = useNavigate();
  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const mutation = useMutation({
    mutationFn: register,
    onSuccess: (user) => navigate(user.role === 'ADMIN' ? '/admin/reports' : '/profile')
  });

  return (
    <main className="auth-shell">
      <form className="form-card" onSubmit={(e) => { e.preventDefault(); mutation.mutate({ fullName, email, password }); }}>
        <h1>Inregistrare</h1>
        <label>Nume complet<input value={fullName} onChange={(e) => setFullName(e.target.value)} required /></label>
        <label>Email<input value={email} onChange={(e) => setEmail(e.target.value)} type="email" required /></label>
        <label>Parola<input value={password} onChange={(e) => setPassword(e.target.value)} type="password" minLength={4} required /></label>
        {mutation.isError && <ErrorMessage error={mutation.error} />}
        <button disabled={mutation.isPending}>{mutation.isPending ? 'Se creeaza...' : 'Creeaza cont'}</button>
        <p className="muted">Ai cont? <Link to="/login">Login</Link></p>
      </form>
    </main>
  );
}
