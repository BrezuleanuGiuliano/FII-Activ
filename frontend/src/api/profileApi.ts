import { http, userParams } from './http';
import type { ProfileDto, ProfileUpdateRequest } from './types';

export async function getProfile(): Promise<ProfileDto> {
  const { data } = await http.get<ProfileDto>('/profile', { params: userParams() });
  return data;
}

export async function updateProfile(request: ProfileUpdateRequest): Promise<ProfileDto> {
  const { data } = await http.put<ProfileDto>('/profile', request, { params: userParams() });
  return data;
}
