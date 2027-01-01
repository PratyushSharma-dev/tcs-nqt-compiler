import { CheckCircle2, Search, X } from 'lucide-react';
import { useEffect, useMemo, useRef, useState } from 'react';
import type { QuestionExamStatus, QuestionSummary } from '../types/api';

interface Props {
  open: boolean;
  questions: QuestionSummary[];
  questionStatuses: QuestionExamStatus[];
  selectedQuestionId: number | null;
  onSelectQuestion: (id: number) => void;
  onClose: () => void;
}

export function QuestionBankModal({
  open,
  questions,
  questionStatuses,
  selectedQuestionId,
  onSelectQuestion,
  onClose,
}: Props) {
  const ref = useRef<HTMLDialogElement | null>(null);
  const searchRef = useRef<HTMLInputElement | null>(null);
  const [query, setQuery] = useState('');
  const [topicFilter, setTopicFilter] = useState('ALL');
  const [diffFilter, setDiffFilter] = useState<'ALL' | 'Easy' | 'Medium' | 'Hard'>('ALL');
  const [statusFilter, setStatusFilter] = useState<'ALL' | 'Accepted' | 'Attempted' | 'Unvisited'>('ALL');

  useEffect(() => {
    const dialog = ref.current;
    if (!dialog) return;
    if (open && !dialog.open) {
      dialog.showModal();
      window.setTimeout(() => searchRef.current?.focus(), 30);
    } else if (!open && dialog.open) {
      dialog.close();
    }
  }, [open]);

  const statusMap = useMemo(() => {
    const m = new Map<number, QuestionExamStatus>();
    for (const st of questionStatuses) m.set(st.questionId, st);
    return m;
  }, [questionStatuses]);

  const topics = useMemo(() => {
    const counts = new Map<string, number>();
    for (const q of questions) {
      counts.set(q.topic, (counts.get(q.topic) ?? 0) + 1);
    }
    return Array.from(counts.entries());
  }, [questions]);

  const solvedCount = useMemo(
    () => questionStatuses.filter((s) => s.bestVerdict === 'Accepted').length,
    [questionStatuses]
  );

  const filtered = useMemo(() => {
    const needle = query.trim().toLowerCase();
    return questions.filter((q) => {
      if (topicFilter !== 'ALL' && q.topic !== topicFilter) return false;
      if (diffFilter !== 'ALL' && q.difficulty !== diffFilter) return false;
      const st = statusMap.get(q.id)?.bestVerdict ?? 'Unvisited';
      if (statusFilter === 'Accepted' && st !== 'Accepted') return false;
      if (statusFilter === 'Unvisited' && st !== 'Unvisited') return false;
      if (statusFilter === 'Attempted' && (st === 'Unvisited' || st === 'Accepted')) return false;
      if (needle) {
        const hay = `q${q.questionNumber} ${q.questionNumber} ${q.title} ${q.topic}`.toLowerCase();
        if (!hay.includes(needle)) return false;
      }
      return true;
    });
  }, [questions, topicFilter, diffFilter, statusFilter, statusMap, query]);

  return (
    <dialog
      ref={ref}
      className="nqt-dialog nqt-dialog--bank"
      aria-labelledby="qbank-title"
      onCancel={(e) => {
        e.preventDefault();
        onClose();
      }}
    >
      <div className="nqt-dialog__header">
        <div>
          <h2 id="qbank-title">TCS NQT Question Bank ({questions.length})</h2>
          <p className="nqt-dialog__sub">
            Solved <strong>{solvedCount}</strong> / {questions.length} · All problems open with a blank stdin/stdout editor
          </p>
        </div>
        <button type="button" className="toolbar-icon-btn" onClick={onClose} aria-label="Close question bank">
          <X size={16} aria-hidden="true" />
        </button>
      </div>

      <div className="qbank-controls">
        <div className="qbank-search">
          <Search size={14} aria-hidden="true" />
          <input
            ref={searchRef}
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search by Q#, title, or topic (e.g. Palindrome, DP, Q42)…"
            aria-label="Search questions"
          />
        </div>

        <select
          className="lang-select"
          value={topicFilter}
          onChange={(e) => setTopicFilter(e.target.value)}
          aria-label="Filter by topic"
        >
          <option value="ALL">All Topics ({questions.length})</option>
          {topics.map(([topic, count]) => (
            <option key={topic} value={topic}>
              {topic} ({count})
            </option>
          ))}
        </select>

        <select
          className="lang-select"
          value={diffFilter}
          onChange={(e) => setDiffFilter(e.target.value as 'ALL' | 'Easy' | 'Medium' | 'Hard')}
          aria-label="Filter by difficulty"
        >
          <option value="ALL">All Levels</option>
          <option value="Easy">Easy</option>
          <option value="Medium">Medium</option>
          <option value="Hard">Hard</option>
        </select>

        <select
          className="lang-select"
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value as 'ALL' | 'Accepted' | 'Attempted' | 'Unvisited')}
          aria-label="Filter by status"
        >
          <option value="ALL">All Status</option>
          <option value="Accepted">Solved</option>
          <option value="Attempted">Attempted</option>
          <option value="Unvisited">Unvisited</option>
        </select>
      </div>

      <div className="qbank-meta">
        Showing <strong>{filtered.length}</strong> of {questions.length} problems
        {(query || topicFilter !== 'ALL' || diffFilter !== 'ALL' || statusFilter !== 'ALL') && (
          <button
            type="button"
            className="mini-btn"
            onClick={() => {
              setQuery('');
              setTopicFilter('ALL');
              setDiffFilter('ALL');
              setStatusFilter('ALL');
            }}
          >
            Reset Filters
          </button>
        )}
      </div>

      <div className="qbank-list" role="list" aria-label="Filtered coding questions">
        {filtered.length === 0 ? (
          <div className="console-empty">No questions match your current filters.</div>
        ) : (
          filtered.map((q) => {
            const st = statusMap.get(q.id);
            const verdict = st?.bestVerdict ?? 'Unvisited';
            const isSelected = q.id === selectedQuestionId;
            return (
              <button
                key={q.id}
                type="button"
                role="listitem"
                className={`qbank-row ${isSelected ? 'is-selected' : ''}`}
                onClick={() => {
                  onSelectQuestion(q.id);
                  onClose();
                }}
              >
                <span className="qbank-row__num">Q{q.questionNumber}</span>
                <span className="qbank-row__main">
                  <span className="qbank-row__title">{q.title}</span>
                  <span className="qbank-row__topic">{q.topic}</span>
                </span>
                <span className={`diff-badge diff-badge--${q.difficulty.toLowerCase()}`}>{q.difficulty}</span>
                <span className="qbank-row__marks">{q.marks}m</span>
                <span className={`verdict-chip verdict-chip--${verdict.toLowerCase().replaceAll(' ', '-')}`}>
                  {verdict === 'Accepted' && <CheckCircle2 size={11} aria-hidden="true" style={{ marginInlineEnd: 3 }} />}
                  {verdict}
                </span>
              </button>
            );
          })
        )}
      </div>
    </dialog>
  );
}
