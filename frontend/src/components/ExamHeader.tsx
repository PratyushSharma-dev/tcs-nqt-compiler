import { CheckCircle2, ChevronLeft, ChevronRight, Clock, List, LogOut, Moon, ShieldCheck, Sun, AlertTriangle } from 'lucide-react';
import { formatClock } from '../lib/languages';
import type { EngineHealth, QuestionExamStatus, QuestionSummary } from '../types/api';

interface Props {
  title: string;
  candidateName: string;
  remainingSeconds: number;
  examStatus: 'ACTIVE' | 'SUBMITTED' | 'EXPIRED';
  questions: QuestionSummary[];
  questionStatuses: QuestionExamStatus[];
  selectedQuestionId: number | null;
  onSelectQuestion: (id: number) => void;
  onOpenBankDialog: () => void;
  onOpenFinishDialog: () => void;
  theme: 'light' | 'dark';
  onToggleTheme: () => void;
  engineHealth: EngineHealth | null;
}

export function ExamHeader({
  title,
  candidateName,
  remainingSeconds,
  examStatus,
  questions,
  questionStatuses,
  selectedQuestionId,
  onSelectQuestion,
  onOpenBankDialog,
  onOpenFinishDialog,
  theme,
  onToggleTheme,
  engineHealth,
}: Props) {
  const isUrgent = examStatus === 'ACTIVE' && remainingSeconds > 0 && remainingSeconds <= 300;
  const isWarn = examStatus === 'ACTIVE' && remainingSeconds > 300 && remainingSeconds <= 900;
  const engineUp = engineHealth?.engine?.status === 'UP';
  const engineLabel = engineUp
    ? engineHealth?.mode === 'judge0'
      ? 'Judge0 Connected'
      : engineHealth?.engine?.sandbox?.networkIsolation
        ? 'Sandboxed Engine'
        : 'Engine Ready'
    : 'Engine Offline';

  const currentIdx = questions.findIndex((q) => q.id === selectedQuestionId);
  const currentQ = currentIdx >= 0 ? questions[currentIdx] : null;
  const solvedCount = questionStatuses.filter((s) => s.bestVerdict === 'Accepted').length;

  return (
    <header className="exam-header">
      <div className="exam-header__brand">
        <div className="exam-brand-badge" aria-hidden="true">
          NQT
        </div>
        <div className="exam-header__titles">
          <h1 className="exam-header__title">{title}</h1>
          <div className="exam-header__meta">
            <span>{candidateName}</span>
            <span aria-hidden="true">·</span>
            <span className={`engine-pill ${engineUp ? 'is-up' : 'is-down'}`} title={`Execution mode: ${engineHealth?.mode ?? 'checking'}`}>
              {engineUp ? <ShieldCheck size={12} aria-hidden="true" /> : <AlertTriangle size={12} aria-hidden="true" />}
              {engineLabel}
            </span>
          </div>
        </div>
      </div>

      <div className="qbank-bar" role="group" aria-label="Question navigation">
        <button
          type="button"
          className="header-icon-btn"
          onClick={() => currentIdx > 0 && onSelectQuestion(questions[currentIdx - 1].id)}
          disabled={currentIdx <= 0}
          aria-label="Previous question"
          title="Previous question"
        >
          <ChevronLeft size={16} aria-hidden="true" />
        </button>

        <button
          type="button"
          className="qbank-trigger"
          onClick={onOpenBankDialog}
          title="Browse and search all questions"
        >
          <List size={14} aria-hidden="true" />
          <span className="qbank-trigger__label">
            {currentQ ? `Q${currentQ.questionNumber} / ${questions.length}: ${currentQ.title}` : `Questions (${questions.length})`}
          </span>
          <span className="qbank-trigger__solved">
            <CheckCircle2 size={12} aria-hidden="true" />
            {solvedCount}/{questions.length}
          </span>
        </button>

        <button
          type="button"
          className="header-icon-btn"
          onClick={() => currentIdx >= 0 && currentIdx < questions.length - 1 && onSelectQuestion(questions[currentIdx + 1].id)}
          disabled={currentIdx < 0 || currentIdx >= questions.length - 1}
          aria-label="Next question"
          title="Next question"
        >
          <ChevronRight size={16} aria-hidden="true" />
        </button>
      </div>

      <div className="exam-header__actions" role="toolbar" aria-label="Exam controls">
        <div
          className={`timer-pill ${isUrgent ? 'is-urgent' : isWarn ? 'is-warn' : ''} ${examStatus !== 'ACTIVE' ? 'is-ended' : ''}`}
          aria-live="off"
          aria-label="Remaining examination time"
        >
          <Clock size={14} aria-hidden="true" />
          <span className="timer-pill__time">
            {examStatus === 'ACTIVE' ? formatClock(remainingSeconds) : examStatus}
          </span>
        </div>

        <button
          type="button"
          className="header-icon-btn"
          onClick={onToggleTheme}
          aria-label={theme === 'light' ? 'Switch to dark theme' : 'Switch to light theme'}
          title={theme === 'light' ? 'Switch to dark theme' : 'Switch to light theme'}
        >
          {theme === 'light' ? <Moon size={16} aria-hidden="true" /> : <Sun size={16} aria-hidden="true" />}
        </button>

        <button type="button" className="finish-btn" onClick={onOpenFinishDialog}>
          <LogOut size={14} aria-hidden="true" />
          <span>{examStatus === 'ACTIVE' ? 'Finish Exam' : 'Summary'}</span>
        </button>
      </div>
    </header>
  );
}
