import { useEffect, useState } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { Link } from 'react-router-dom';
import { getProfile, updateProfile } from '../api/profileApi';
import { getCurrentUserId } from '../api/http';
import type { ProfileUpdateRequest } from '../api/types';
import { LoadingState } from '../components/LoadingState';
import { ErrorMessage } from '../components/ErrorMessage';

export function ProfilePage() {
  const queryClient = useQueryClient();
  const userId = getCurrentUserId();
  const { data, isLoading, error } = useQuery({ queryKey: ['profile'], queryFn: getProfile, enabled: !!userId });
  const [form, setForm] = useState<ProfileUpdateRequest>({});
  const [successMessage, setSuccessMessage] = useState('');
  const mutation = useMutation({
    mutationFn: updateProfile,
    onSuccess: () => {
      setSuccessMessage('Profilul a fost salvat.');
      queryClient.invalidateQueries({ queryKey: ['profile'] });
    }
  });

  useEffect(() => {
    if (data) {
      setForm({
        birthDate: data.birthDate || '',
        gender: data.gender || '',
        heightCm: data.heightCm ?? null,
        weightKg: data.weightKg ?? null,
        city: data.city || '',
        phone: data.phone || '',
        occupation: data.occupation || ''
      });
    }
  }, [data]);

  if (!userId) return (
    <main className="page-shell">
      <div className="error-box">
        Trebuie sa fii autentificat pentru a vedea profilul. <Link to="/login">Mergi la login</Link>
      </div>
    </main>
  );
  if (isLoading) return <LoadingState />;
  if (error) return (
    <main className="page-shell">
      <ErrorMessage error={error} />
      <Link className="button-link" to="/dashboard">Inapoi la Dashboard</Link>
    </main>
  );

  return (
    <main className="page-shell">
      <section className="page-heading sport-heading">
        <p className="eyebrow">Date personale</p>
        <h1>Profil</h1>
        <p>Informatii folosite pentru prezentarea istoricului si fluxul utilizatorului.</p>
      </section>
      {data && (
        <section className="card profile-summary">
          <div>
            <span className="eyebrow">Cont</span>
            <h2>{data.fullName || 'Utilizator'}</h2>
            <p className="muted">{data.email}</p>
          </div>
          <div className="metric-row">
            <span>Prenume <strong>{data.firstName || '-'}</strong></span>
            <span>Nume <strong>{data.lastName || '-'}</strong></span>
            <span>Ocupatie <strong>{data.occupation || '-'}</strong></span>
          </div>
        </section>
      )}
      <form className="form-card wide" onSubmit={(e) => { e.preventDefault(); mutation.mutate(form); }}>
        <div className="form-grid two">
          <label>Prenume<input value={data?.firstName || ''} disabled /></label>
          <label>Nume<input value={data?.lastName || ''} disabled /></label>
          <label>Email<input value={data?.email || ''} disabled /></label>
          <label>Ocupatie<input value={form.occupation || ''} onChange={(e) => { setSuccessMessage(''); setForm({ ...form, occupation: e.target.value }); }} /></label>
          <label>Data nasterii<input type="date" value={form.birthDate || ''} onChange={(e) => setForm({ ...form, birthDate: e.target.value })} /></label>
          <label>Gen<input value={form.gender || ''} onChange={(e) => setForm({ ...form, gender: e.target.value })} /></label>
          <label>Inaltime cm<input type="number" value={form.heightCm ?? ''} onChange={(e) => setForm({ ...form, heightCm: e.target.value ? Number(e.target.value) : null })} /></label>
          <label>Greutate kg<input type="number" step="0.1" value={form.weightKg ?? ''} onChange={(e) => setForm({ ...form, weightKg: e.target.value ? Number(e.target.value) : null })} /></label>
          <label>Oras<input value={form.city || ''} onChange={(e) => setForm({ ...form, city: e.target.value })} /></label>
          <label>Telefon<input value={form.phone || ''} onChange={(e) => setForm({ ...form, phone: e.target.value })} /></label>
        </div>
        {successMessage && <div className="success-box">{successMessage}</div>}
        {mutation.isError && <ErrorMessage error={mutation.error} />}
        <button disabled={mutation.isPending}>{mutation.isPending ? 'Se salveaza...' : 'Salveaza modificarile'}</button>
      </form>
    </main>
  );
}
