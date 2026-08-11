import { http, userParams } from './http';
import type { SportRecommendationDto } from './types';

export async function generateRecommendations(questionnaireId: number): Promise<SportRecommendationDto[]> {
  const { data } = await http.post<SportRecommendationDto[]>(`/recommendations/generate/${questionnaireId}`, null, { params: userParams() });
  return data;
}

export async function getRecommendations(questionnaireId: number): Promise<SportRecommendationDto[]> {
  const { data } = await http.get<SportRecommendationDto[]>(`/recommendations/${questionnaireId}`, { params: userParams() });
  return data;
}
