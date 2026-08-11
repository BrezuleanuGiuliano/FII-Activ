import { Link } from 'react-router-dom';
import { getCurrentUserId, getCurrentUserRole, isAdmin } from '../utils/auth';
import { Activity, BarChart3, History, PackageCheck, Settings, Target, Warehouse } from 'lucide-react';

export function DashboardPage() {
  const userId = getCurrentUserId();
  const role = getCurrentUserRole();
  const admin = isAdmin();
  return (
    <main className="page-shell">
      <section className="dashboard-hero">
        <div className="hero-copy">
          <h1>Descopera sportul potrivit pentru tine</h1>
          <p className="hero-subtitle">
            Completeaza chestionarul, primeste recomandari inteligente si alege echipamentul potrivit nivelului tau.
          </p>
          <p className="current-user">Utilizator curent: <strong>{userId ? `#${userId}` : 'neautentificat'}</strong>{role && <span className="role-pill">{role}</span>}</p>
          {!userId && <p className="hero-note"><Link to="/login">Autentifica-te</Link> sau <Link to="/register">creeaza cont</Link> pentru fluxul complet.</p>}
          {admin ? (
            <div className="hero-actions">
              <Link className="button-link hero-primary" to="/admin/reports">Rapoarte admin</Link>
              <Link className="button-link secondary ghost" to="/admin/products">Gestioneaza produse</Link>
            </div>
          ) : (
            <>
              <div className="hero-actions">
                <Link className="button-link hero-primary" to="/questionnaire">Incepe chestionarul</Link>
                <Link className="button-link secondary ghost" to="/products">Vezi produse</Link>
              </div>
              <div className="hero-process">
                {['Chestionar', 'Recomandari', 'Pachet', 'Comanda'].map((step, index) => (
                  <span key={step}><b>{index + 1}</b>{step}</span>
                ))}
              </div>
            </>
          )}
        </div>
        <div className="hero-art">
          <img className="hero-photo hero-logo-art" src="/brand/fii-activ-symbol.png" alt="Fii Activ" />
        </div>
      </section>
      <section className="benefit-grid">
        {admin ? (
          <>
            <article className="card benefit-card"><Settings /><h3>Produse admin</h3><p>Adaugi si editezi produse cu categorii reale din baza de date.</p></article>
            <article className="card benefit-card"><Warehouse /><h3>Stocuri</h3><p>Actualizezi inventarul si verifici produsele sub limita minima.</p></article>
            <article className="card benefit-card"><BarChart3 /><h3>Rapoarte</h3><p>Urmaresti recomandari, venituri, conversii si distributia pe nivel.</p></article>
          </>
        ) : (
          <>
            <article className="card benefit-card"><Target /><h3>Recomandari personalizate</h3><p>Scoruri calculate in PostgreSQL pe baza raspunsurilor tale.</p></article>
            <article className="card benefit-card"><PackageCheck /><h3>Echipamente pe nivel</h3><p>Pachete generate automat in functie de sport, buget si stoc.</p></article>
            <article className="card benefit-card"><History /><h3>Comenzi si istoric</h3><p>Pastrezi evidenta chestionarelor, pachetelor si comenzilor.</p></article>
            <article className="card benefit-card"><Activity /><h3>Flux complet</h3><p>De la profil sportiv la comanda, fara date mock in fluxurile principale.</p></article>
          </>
        )}
      </section>
    </main>
  );
}
