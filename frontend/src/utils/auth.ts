import type { UserDto } from '../api/types';

const USER_ID_KEY = 'sportshop.userId';
const FULL_NAME_KEY = 'sportshop.fullName';
const EMAIL_KEY = 'sportshop.email';
const ROLE_KEY = 'sportshop.role';

export function getCurrentUserId(): number | null {
  const value = localStorage.getItem(USER_ID_KEY);
  const parsed = value ? Number(value) : NaN;
  return Number.isFinite(parsed) && parsed > 0 ? parsed : null;
}

export function getCurrentUserRole(): string | null {
  return localStorage.getItem(ROLE_KEY);
}

export function getCurrentUserName(): string | null {
  return localStorage.getItem(FULL_NAME_KEY);
}

export function isAdmin(): boolean {
  return getCurrentUserRole() === 'ADMIN';
}

export function isLoggedIn(): boolean {
  return getCurrentUserId() !== null;
}

export function setCurrentUser(user: UserDto) {
  localStorage.setItem(USER_ID_KEY, String(user.userId));
  localStorage.setItem(FULL_NAME_KEY, user.fullName);
  localStorage.setItem(EMAIL_KEY, user.email);
  localStorage.setItem(ROLE_KEY, user.role);
}

export function logout() {
  localStorage.removeItem(USER_ID_KEY);
  localStorage.removeItem(FULL_NAME_KEY);
  localStorage.removeItem(EMAIL_KEY);
  localStorage.removeItem(ROLE_KEY);
}
