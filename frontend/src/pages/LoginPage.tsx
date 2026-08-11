import { useState } from 'react';
import { useMutation } from '@tanstack/react-query';
import { Link, useNavigate } from 'react-router-dom';
import { login } from '../api/authApi';
import { ErrorMessage } from '../components/ErrorMessage';

export function LoginPage() {
  const navigate = useNavigate();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const mutation = useMutation({
    mutationFn: login,
    onSuccess: (user) => navigate(user.role === 'ADMIN' ? '/admin/reports' : '/dashboard')
  });

  return (
    <main className="auth-shell">
      <form className="form-card" onSubmit={(e) => { e.preventDefault(); mutation.mutate({ email, password }); }}>
        <h1>Login</h1>
        <label>Email<input value={email} onChange={(e) => setEmail(e.target.value)} type="email" required /></label>
        <label>Parola<input value={password} onChange={(e) => setPassword(e.target.value)} type="password" required /></label>
        {mutation.isError && <ErrorMessage error={mutation.error} />}
        <button disabled={mutation.isPending}>{mutation.isPending ? 'Se verifica...' : 'Intra in cont'}</button>
        <p className="muted">Nu ai cont? <Link to="/register">Creeaza unul</Link></p>
      </form>
    </main>
  );
}
