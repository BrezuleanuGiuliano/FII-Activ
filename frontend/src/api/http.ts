import axios, { AxiosError } from 'axios';
import type { ApiError } from './types';
import type { UserDto } from './types';
import { getCurrentUserId as readCurrentUserId, logout as clearAuth, setCurrentUser as saveAuthUser } from '../utils/auth';

export const http = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || 'http://localhost:8081/api',
  headers: { 'Content-Type': 'application/json' }
});

http.interceptors.request.use((config) => {
  const userId = readCurrentUserId();
  if (userId) {
    config.headers.set('X-User-Id', String(userId));
  }
  return config;
});

export function getCurrentUserId(): number | null {
  return readCurrentUserId();
}

export function setCurrentUser(user: UserDto) {
  saveAuthUser(user);
}

export function clearCurrentUser() {
  clearAuth();
}

export function userParams() {
  const userId = getCurrentUserId();
  if (!userId) throw new Error('Nu este selectat niciun utilizator. Autentifica-te sau creeaza un cont.');
  return { userId };
}

export function errorMessage(error: unknown): string {
  const axiosError = error as AxiosError<ApiError>;
  return axiosError.response?.data?.message || axiosError.message || 'A aparut o eroare.';
}
