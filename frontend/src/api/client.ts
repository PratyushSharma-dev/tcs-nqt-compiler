import type {
  DraftItem,
  EngineHealth,
  ExamSession,
  ExecuteResponse,
  LanguageKey,
  LanguageOption,
  QuestionDetail,
  QuestionSummary,
  SubmissionResponse,
} from '../types/api';

const BASE = '/api';

async function request<T>(path: string, init?: RequestInit): Promise<T> {
  const res = await fetch(`${BASE}${path}`, {
    ...init,
    headers: {
      'Content-Type': 'application/json',
      Accept: 'application/json',
      ...(init?.headers ?? {}),
    },
  });
  if (!res.ok) {
    let message = `Request failed (${res.status})`;
    try {
      const payload = await res.json();
      if (payload?.error) message = String(payload.error);
      if (payload?.details) {
        const parts = Object.values(payload.details).join(' ');
        if (parts) message = `${message} ${parts}`;
      }
    } catch {
      // Ignore parse failure
    }
    throw new Error(message);
  }
  return res.json() as Promise<T>;
}

export const api = {
  getLanguages: () => request<LanguageOption[]>('/languages'),
  getEngineHealth: () => request<EngineHealth>('/engine/health'),
  getQuestions: () => request<QuestionSummary[]>('/questions'),
  getQuestion: (id: number) => request<QuestionDetail>(`/questions/${id}`),

  createExamSession: (body?: { candidateName?: string; title?: string; durationMinutes?: number }) =>
    request<ExamSession>('/exam-sessions', {
      method: 'POST',
      body: JSON.stringify(body ?? {}),
    }),
  getExamSession: (sessionId: string) => request<ExamSession>(`/exam-sessions/${sessionId}`),
  finishExamSession: (sessionId: string) =>
    request<ExamSession>(`/exam-sessions/${sessionId}/finish`, { method: 'POST' }),

  getDrafts: (sessionId: string) => request<DraftItem[]>(`/exam-sessions/${sessionId}/drafts`),
  saveDraft: (sessionId: string, body: { questionId: number; language: LanguageKey; sourceCode: string }) =>
    request<DraftItem>(`/exam-sessions/${sessionId}/drafts`, {
      method: 'PUT',
      body: JSON.stringify(body),
    }),

  runCode: (body: {
    questionId: number;
    sessionId?: string;
    language: LanguageKey;
    sourceCode: string;
    customInput: string;
  }) =>
    request<ExecuteResponse>('/execute', {
      method: 'POST',
      body: JSON.stringify(body),
    }),

  submitCode: (body: {
    questionId: number;
    sessionId?: string;
    language: LanguageKey;
    sourceCode: string;
  }) =>
    request<SubmissionResponse>('/submissions', {
      method: 'POST',
      body: JSON.stringify(body),
    }),

  getQuestionSubmissions: (sessionId: string, questionId: number) =>
    request<SubmissionResponse[]>(`/exam-sessions/${sessionId}/questions/${questionId}/submissions`),
};
