import { Award, CheckCircle2, RotateCcw, X } from 'lucide-react';
import { useEffect, useRef } from 'react';
import type { ExamSession } from '../types/api';

interface Props {
  open: boolean;
  session: ExamSession | null;
  onClose: () => void;
  onConfirmFinish: () => void;
  onStartNewExam: () => void;
  isFinishing: boolean;
}

export function ExamSummaryModal({
  open,
  session,
  onClose,
  onConfirmFinish,
  onStartNewExam,
  isFinishing,
}: Props) {
  const ref = useRef<HTMLDialogElement | null>(null);

  useEffect(() => {
    const dialog = ref.current;
    if (!dialog) return;
    if (open && !dialog.open) {
      dialog.showModal();
    } else if (!open && dialog.open) {
      dialog.close();
    }
  }, [open]);

  if (!session) return null;

  const isActive = session.status === 'ACTIVE';

  return (
    <dialog
      ref={ref}
      className="nqt-dialog nqt-dialog--wide"
      aria-labelledby="exam-summary-title"
      onCancel={(e) => {
        e.preventDefault();
        onClose();
      }}
    >
      <div className="nqt-dialog__header">
        <div>
          <h2 id="exam-summary-title">{isActive ? 'Finish Examination?' : 'Examination Summary'}</h2>
          <p className="nqt-dialog__sub">
            {session.title} · Status: <strong>{session.status}</strong>
          </p>
        </div>
        <button type="button" className="toolbar-icon-btn" onClick={onClose} aria-label="Close summary dialog">
          <X size={16} aria-hidden="true" />
        </button>
      </div>

      <div className="score-card">
        <Award size={22} aria-hidden="true" />
        <div>
          <div className="score-card__label">Total Score</div>
          <div className="score-card__value">
            {session.totalScore} / {session.maxScore} marks
          </div>
        </div>
      </div>

      <div className="tc-table-wrap">
        <table className="tc-table">
          <thead>
            <tr>
              <th>Question</th>
              <th>Verdict</th>
              <th>Test Cases</th>
              <th>Score</th>
              <th>Attempts</th>
            </tr>
          </thead>
          <tbody>
            {session.questionStatuses.map((qs) => (
              <tr key={qs.questionId}>
                <td>
                  <strong>Q{qs.questionNumber}.</strong> {qs.title}
                </td>
                <td>
                  <span className={`verdict-chip verdict-chip--${qs.bestVerdict.toLowerCase().replaceAll(' ', '-')}`}>
                    {qs.bestVerdict}
                  </span>
                </td>
                <td className="mono-cell">
                  {qs.bestPassedCount} / {qs.totalCount}
                </td>
                <td className="mono-cell">
                  {qs.earnedMarks} / {qs.marks}
                </td>
                <td className="mono-cell">{qs.attemptCount}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <div className="nqt-dialog__actions">
        <button type="button" className="btn-secondary" onClick={onClose}>
          {isActive ? 'Continue Exam' : 'Close'}
        </button>
        {isActive ? (
          <button type="button" className="btn-submit" onClick={onConfirmFinish} disabled={isFinishing}>
            <CheckCircle2 size={14} aria-hidden="true" />
            {isFinishing ? 'Finishing…' : 'Confirm & Finish Exam'}
          </button>
        ) : (
          <button type="button" className="btn-run" onClick={onStartNewExam}>
            <RotateCcw size={14} aria-hidden="true" />
            Start New Timed Exam
          </button>
        )}
      </div>
    </dialog>
  );
}
