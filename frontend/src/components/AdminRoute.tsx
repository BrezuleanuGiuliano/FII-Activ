import type { ReactNode } from 'react';
import { Link } from 'react-router-dom';
import { isAdmin } from '../utils/auth';

export function AdminRoute({ children }: { children: ReactNode }) {
  if (!isAdmin()) {
    return (
      <main className="page-shell">
        <div className="state-box">
          <h2>Nu ai acces la aceasta sectiune</h2>
          <p className="muted">Pentru paginile de administrare este necesar rolul ADMIN.</p>
          <Link className="button-link" to="/dashboard">Inapoi la Dashboard</Link>
        </div>
      </main>
    );
  }

  return <>{children}</>;
}
