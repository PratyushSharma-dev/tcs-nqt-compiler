import { ArrowLeft, ArrowRight, ClipboardCopy, Check, CornerDownLeft, Clock, Cpu, Terminal } from 'lucide-react';
import { useState } from 'react';
import { formatMemory } from '../lib/languages';
import type { QuestionDetail, QuestionExamStatus } from '../types/api';

interface Props {
  question: QuestionDetail | null;
  questionStatus: QuestionExamStatus | undefined;
  totalQuestions: number;
  hasPrev: boolean;
  hasNext: boolean;
  onPrev: () => void;
  onNext: () => void;
  onLoadSampleInput: (sampleInput: string) => void;
  onAnnounce: (msg: string) => void;
}

export function ProblemPanel({
  question,
  questionStatus,
  totalQuestions,
  hasPrev,
  hasNext,
  onPrev,
  onNext,
  onLoadSampleInput,
  onAnnounce,
}: Props) {
  const [copiedField, setCopiedField] = useState<'input' | 'output' | null>(null);

  if (!question) {
    return (
      <section className="problem-panel" aria-label="Problem statement">
        <div className="problem-panel__empty">Loading question…</div>
      </section>
    );
  }

  const copyText = async (text: string, field: 'input' | 'output') => {
    try {
      await navigator.clipboard.writeText(text);
      setCopiedField(field);
      onAnnounce(`Sample ${field} copied to clipboard`);
      window.setTimeout(() => setCopiedField(null), 1600);
    } catch {
      onAnnounce(`Failed to copy sample ${field}`);
    }
  };

  return (
    <section className="problem-panel" aria-label={`Question ${question.questionNumber}: ${question.title}`}>
      <div className="problem-panel__scroll">
        <div className="problem-meta-row">
          <span className="q-number-badge">
            Question {question.questionNumber} of {totalQuestions}
          </span>
          <span className={`diff-badge diff-badge--${question.difficulty.toLowerCase()}`}>
            {question.difficulty}
          </span>
          <span className="marks-badge">{question.marks} Marks</span>
          {questionStatus && questionStatus.bestVerdict !== 'Unvisited' && (
            <span
              className={`verdict-chip verdict-chip--${questionStatus.bestVerdict.toLowerCase().replaceAll(' ', '-')}`}
            >
              {questionStatus.bestVerdict}
              {questionStatus.totalCount > 0 && questionStatus.attemptCount > 0
                ? ` (${questionStatus.bestPassedCount}/${questionStatus.totalCount})`
                : ''}
            </span>
          )}
        </div>

        <h2 className="problem-title">{question.title}</h2>
        <div className="problem-topic">{question.topic}</div>

        <div className="limits-bar" aria-label="Execution limits">
          <span className="limit-item">
            <Clock size={13} aria-hidden="true" />
            Time: <strong>{(question.timeLimitMs / 1000).toFixed(1)} s</strong>
          </span>
          <span className="limit-item">
            <Cpu size={13} aria-hidden="true" />
            Memory: <strong>{formatMemory(question.memoryLimitKb)}</strong>
          </span>
          <span className="limit-item">
            <Terminal size={13} aria-hidden="true" />
            Full Program (stdin/stdout)
          </span>
        </div>

        <article className="problem-section">
          <h3>Problem Statement</h3>
          <div className="problem-prose">
            {question.problemStatement.split('\n\n').map((para, i) => (
              <p key={i}>{para}</p>
            ))}
          </div>
        </article>

        <article className="problem-section">
          <h3>Input Format</h3>
          <div className="problem-prose">
            {question.inputFormat.split('\n').map((line, i) => (
              <p key={i}>{line}</p>
            ))}
          </div>
        </article>

        <article className="problem-section">
          <h3>Output Format</h3>
          <div className="problem-prose">
            {question.outputFormat.split('\n').map((line, i) => (
              <p key={i}>{line}</p>
            ))}
          </div>
        </article>

        <article className="problem-section">
          <h3>Constraints</h3>
          <pre className="constraints-box">{question.constraintsText}</pre>
        </article>

        <article className="problem-section">
          <h3>Sample Test Case</h3>
          <div className="sample-grid">
            <div className="sample-card">
              <div className="sample-card__header">
                <span>Sample Input</span>
                <div className="sample-card__actions">
                  <button
                    type="button"
                    className="mini-btn"
                    onClick={() => onLoadSampleInput(question.sampleInput)}
                    title="Copy sample input into Custom Input panel"
                  >
                    <CornerDownLeft size={12} aria-hidden="true" />
                    Use Input
                  </button>
                  <button
                    type="button"
                    className="mini-btn mini-btn--icon"
                    onClick={() => copyText(question.sampleInput, 'input')}
                    aria-label="Copy sample input"
                    title="Copy sample input"
                  >
                    {copiedField === 'input' ? <Check size={12} aria-hidden="true" /> : <ClipboardCopy size={12} aria-hidden="true" />}
                  </button>
                </div>
              </div>
              <pre className="sample-card__body">{question.sampleInput}</pre>
            </div>

            <div className="sample-card">
              <div className="sample-card__header">
                <span>Sample Output</span>
                <div className="sample-card__actions">
                  <button
                    type="button"
                    className="mini-btn mini-btn--icon"
                    onClick={() => copyText(question.sampleOutput, 'output')}
                    aria-label="Copy sample output"
                    title="Copy sample output"
                  >
                    {copiedField === 'output' ? <Check size={12} aria-hidden="true" /> : <ClipboardCopy size={12} aria-hidden="true" />}
                  </button>
                </div>
              </div>
              <pre className="sample-card__body">{question.sampleOutput}</pre>
            </div>
          </div>

          {question.sampleExplanation && (
            <div className="sample-explanation">
              <strong>Explanation: </strong>
              {question.sampleExplanation}
            </div>
          )}
        </article>

        <div className="hidden-tc-note">
          <strong>Evaluation Note:</strong> Submit Code executes your standalone program independently against{' '}
          <strong>{question.hiddenTestCaseCount} hidden test cases</strong> using stdin/stdout. Hidden inputs and
          expected outputs are never revealed.
        </div>
      </div>

      <footer className="problem-panel__footer">
        <button type="button" className="nav-btn" onClick={onPrev} disabled={!hasPrev}>
          <ArrowLeft size={14} aria-hidden="true" />
          Previous
        </button>
        <span className="nav-progress">
          {question.questionNumber} / {totalQuestions}
        </span>
        <button type="button" className="nav-btn" onClick={onNext} disabled={!hasNext}>
          Next
          <ArrowRight size={14} aria-hidden="true" />
        </button>
      </footer>
    </section>
  );
}
