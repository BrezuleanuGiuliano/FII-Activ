import { http, userParams } from './http';
import type { QuestionDto, QuestionnaireCreateRequest, QuestionnaireDto } from './types';

export async function getQuestions(): Promise<QuestionDto[]> {
  const { data } = await http.get<QuestionDto[]>('/questionnaire/questions');
  return data;
}

export async function createQuestionnaire(request: QuestionnaireCreateRequest): Promise<QuestionnaireDto> {
  const { data } = await http.post<QuestionnaireDto>('/questionnaire', request, { params: userParams() });
  return data;
}

export async function getQuestionnaireHistory(): Promise<QuestionnaireDto[]> {
  const { data } = await http.get<QuestionnaireDto[]>('/questionnaire/history', { params: userParams() });
  return data;
}
