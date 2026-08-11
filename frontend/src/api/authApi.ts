import { http, setCurrentUser } from './http';
import type { LoginRequest, RegisterRequest, UserDto } from './types';

export async function register(request: RegisterRequest): Promise<UserDto> {
  const { data } = await http.post<UserDto>('/auth/register', request);
  setCurrentUser(data);
  return data;
}

export async function login(request: LoginRequest): Promise<UserDto> {
  const { data } = await http.post<UserDto>('/auth/login', request);
  setCurrentUser(data);
  return data;
}
