export type LanguageKey = 'java' | 'python' | 'cpp';

export type Verdict =
  | 'Accepted'
  | 'Wrong Answer'
  | 'Compilation Error'
  | 'Runtime Error'
  | 'Time Limit Exceeded'
  | 'Memory Limit Exceeded';

export interface LanguageOption {
  key: LanguageKey;
  id: number;
  name: string;
  monaco: string;
  extension: string;
}

export interface QuestionSummary {
  id: number;
  questionNumber: number;
  slug: string;
  title: string;
  difficulty: string;
  marks: number;
  topic: string;
  timeLimitMs: number;
  memoryLimitKb: number;
  hiddenTestCaseCount: number;
}

export interface QuestionDetail extends QuestionSummary {
  problemStatement: string;
  inputFormat: string;
  outputFormat: string;
  constraintsText: string;
  sampleInput: string;
  sampleOutput: string;
  sampleExplanation: string | null;
  comparisonMode: string;
}

export interface ExecuteResponse {
  verdict: Verdict;
  statusId: number;
  statusDescription: string;
  stdout: string;
  stderr: string;
  compileOutput: string;
  message: string;
  timeMs: number;
  wallTimeMs: number;
  compileTimeMs: number;
  memoryKb: number;
  exitCode: number | null;
  language: LanguageKey;
  languageId: number;
  timeLimitMs: number;
  memoryLimitKb: number;
  engineMode: string;
  isolationMode: string;
  truncated: boolean;
  executedAt: string;
}

export interface CaseResult {
  caseNumber: number;
  verdict: Verdict;
  timeMs: number;
  memoryKb: number;
  exitCode: number | null;
}

export interface SubmissionResponse {
  submissionId: string;
  questionId: number;
  language: LanguageKey;
  languageId: number;
  verdict: Verdict;
  passedCount: number;
  totalCount: number;
  compileOutput: string;
  stderr: string;
  compileTimeMs: number;
  maxTimeMs: number;
  totalTimeMs: number;
  maxMemoryKb: number;
  timeLimitMs: number;
  memoryLimitKb: number;
  engineMode: string;
  isolationMode: string;
  reusedCompilation: boolean;
  caseResults: CaseResult[];
  createdAt: string;
}

export interface QuestionExamStatus {
  questionId: number;
  questionNumber: number;
  title: string;
  marks: number;
  bestVerdict: string;
  bestPassedCount: number;
  totalCount: number;
  earnedMarks: number;
  attemptCount: number;
  hasDraft: boolean;
}

export interface ExamSession {
  id: string;
  candidateName: string;
  title: string;
  durationMinutes: number;
  startedAt: string;
  endsAt: string;
  submittedAt: string | null;
  status: 'ACTIVE' | 'SUBMITTED' | 'EXPIRED';
  totalScore: number;
  maxScore: number;
  remainingSeconds: number;
  questionStatuses: QuestionExamStatus[];
}

export interface DraftItem {
  questionId: number;
  language: LanguageKey;
  sourceCode: string;
  updatedAt: string;
}

export interface EngineHealth {
  mode: string;
  engine: {
    status: string;
    engine?: string;
    sandbox?: {
      networkIsolation?: boolean;
      filesystemIsolation?: boolean;
      macosSeatbeltAvailable?: boolean;
    };
  };
}
