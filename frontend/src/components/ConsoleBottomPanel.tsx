import { AlertCircle, CheckCircle2, Clock, Cpu, CornerDownLeft, FileWarning, Terminal, Trash2, XCircle } from 'lucide-react';
import { useEffect, useRef } from 'react';
import { formatDuration, formatMemory } from '../lib/languages';
import type { ExecuteResponse, SubmissionResponse } from '../types/api';

export type ConsoleTab = 'input' | 'output' | 'compile' | 'details';

interface Props {
  activeTab: ConsoleTab;
  onSelectTab: (tab: ConsoleTab) => void;
  customInput: string;
  onChangeCustomInput: (value: string) => void;
  sampleInput: string;
  lastRun: ExecuteResponse | null;
  lastSubmission: SubmissionResponse | null;
  lastMode: 'run' | 'submit' | null;
  errorMessage: string | null;
  isBusy: boolean;
}

const TAB_DEFS: { id: ConsoleTab; label: string }[] = [
  { id: 'input', label: 'Custom Input' },
  { id: 'output', label: 'Output' },
  { id: 'compile', label: 'Compilation Error' },
  { id: 'details', label: 'Execution Details' },
];

function verdictClass(verdict: string): string {
  return `verdict-chip verdict-chip--${verdict.toLowerCase().replaceAll(' ', '-')}`;
}

export function ConsoleBottomPanel({
  activeTab,
  onSelectTab,
  customInput,
  onChangeCustomInput,
  sampleInput,
  lastRun,
  lastSubmission,
  lastMode,
  errorMessage,
  isBusy,
}: Props) {
  const tablistRef = useRef<HTMLDivElement | null>(null);
  const tabRefs = useRef<Record<ConsoleTab, HTMLButtonElement | null>>({
    input: null,
    output: null,
    compile: null,
    details: null,
  });

  // Roving tabindex fallback only when native focusgroup is unsupported
  useEffect(() => {
    const el = tablistRef.current;
    if (!el || Object.hasOwn(HTMLElement.prototype, 'focusGroup')) return;
    const buttons = TAB_DEFS.map((t) => tabRefs.current[t.id]).filter(Boolean) as HTMLButtonElement[];
    buttons.forEach((btn) => {
      btn.tabIndex = btn.dataset.tabId === activeTab ? 0 : -1;
    });

    const onKeyDown = (e: KeyboardEvent) => {
      const idx = TAB_DEFS.findIndex((t) => t.id === activeTab);
      if (idx === -1) return;
      let nextIdx = -1;
      if (e.key === 'ArrowRight') nextIdx = (idx + 1) % TAB_DEFS.length;
      else if (e.key === 'ArrowLeft') nextIdx = (idx - 1 + TAB_DEFS.length) % TAB_DEFS.length;
      else if (e.key === 'Home') nextIdx = 0;
      else if (e.key === 'End') nextIdx = TAB_DEFS.length - 1;
      if (nextIdx !== -1) {
        e.preventDefault();
        const nextTab = TAB_DEFS[nextIdx].id;
        onSelectTab(nextTab);
        tabRefs.current[nextTab]?.focus();
      }
    };

    el.addEventListener('keydown', onKeyDown);
    return () => el.removeEventListener('keydown', onKeyDown);
  }, [activeTab, onSelectTab]);

  // Keep selected tab scrolled into view inside horizontal tablist
  useEffect(() => {
    const btn = tabRefs.current[activeTab];
    btn?.scrollIntoView({ block: 'nearest', inline: 'nearest' });
  }, [activeTab]);

  const activeCompileOutput =
    lastMode === 'submit'
      ? lastSubmission?.compileOutput ?? ''
      : lastRun?.compileOutput ?? '';
  const hasCompileError =
    (lastMode === 'submit' && lastSubmission?.verdict === 'Compilation Error') ||
    (lastMode === 'run' && lastRun?.verdict === 'Compilation Error') ||
    activeCompileOutput.trim().length > 0;

  const inputBytes = new TextEncoder().encode(customInput).length;
  const inputLines = customInput.length === 0 ? 0 : customInput.split('\n').length;

  const activeVerdict =
    lastMode === 'submit' ? lastSubmission?.verdict : lastRun?.verdict;

  return (
    <section className="console-panel" aria-label="Input, output, and execution details">
      <div
        ref={tablistRef}
        className="console-tablist"
        // @ts-expect-error focusgroup is a progressive-enhancement HTML attribute per modern web guidance
        focusgroup="tablist nomemory"
        role="tablist"
        aria-label="Execution console panels"
      >
        {TAB_DEFS.map((t) => {
          const selected = activeTab === t.id;
          return (
            <button
              key={t.id}
              ref={(node) => {
                tabRefs.current[t.id] = node;
              }}
              data-tab-id={t.id}
              type="button"
              role="tab"
              id={`console-tab-${t.id}`}
              aria-selected={selected}
              // @ts-expect-error focusgroupstart is a progressive-enhancement HTML attribute
              focusgroupstart={selected ? '' : undefined}
              className="console-tab"
              onClick={() => onSelectTab(t.id)}
            >
              <span>{t.label}</span>
              {t.id === 'compile' && hasCompileError && (
                <span className="tab-dot tab-dot--error" aria-label="Has compilation output" />
              )}
              {t.id === 'output' && activeVerdict && (
                <span
                  className={`tab-dot ${activeVerdict === 'Accepted' ? 'tab-dot--ok' : 'tab-dot--warn'}`}
                  aria-label={activeVerdict}
                />
              )}
            </button>
          );
        })}

        <div className="console-tablist__status">
          {isBusy ? (
            <span className="status-inline">Executing in isolated sandbox…</span>
          ) : activeVerdict ? (
            <span className={verdictClass(activeVerdict)}>
              {lastMode === 'submit' && lastSubmission
                ? `${activeVerdict} · ${lastSubmission.passedCount}/${lastSubmission.totalCount}`
                : activeVerdict}
            </span>
          ) : null}
        </div>
      </div>

      <div className="console-panels-grid">
        {/* Custom Input Panel */}
        <div
          role="tabpanel"
          aria-labelledby="console-tab-input"
          hidden={activeTab !== 'input'}
          className="console-tabpanel-slot"
        >
          <div className="console-tabpanel-inner">
            <div className="input-toolbar">
              <span className="input-stats">
                {inputLines} lines · {customInput.length} chars · {inputBytes} bytes (exact stdin preserved)
              </span>
              <div className="input-toolbar__actions">
                <button
                  type="button"
                  className="mini-btn"
                  onClick={() => onChangeCustomInput(sampleInput)}
                >
                  <CornerDownLeft size={12} aria-hidden="true" />
                  Load Sample
                </button>
                <button
                  type="button"
                  className="mini-btn"
                  onClick={() => onChangeCustomInput('')}
                  disabled={!customInput}
                >
                  <Trash2 size={12} aria-hidden="true" />
                  Clear
                </button>
              </div>
            </div>
            <textarea
              className="stdin-textarea"
              value={customInput}
              onChange={(e) => onChangeCustomInput(e.target.value)}
              placeholder="Enter custom multiline input passed verbatim to stdin (spaces, tabs, and newlines are preserved)…"
              spellCheck={false}
              autoComplete="off"
              autoCorrect="off"
              autoCapitalize="off"
              aria-label="Custom standard input (stdin)"
            />
          </div>
        </div>

        {/* Output Panel */}
        <div
          role="tabpanel"
          aria-labelledby="console-tab-output"
          hidden={activeTab !== 'output'}
          tabIndex={activeTab === 'output' ? 0 : undefined}
          className="console-tabpanel-slot"
        >
          <div className="console-tabpanel-inner console-scroll">
            {errorMessage && (
              <div className="alert-banner alert-banner--error" role="alert">
                <AlertCircle size={15} aria-hidden="true" />
                <span>{errorMessage}</span>
              </div>
            )}

            {isBusy && (
              <div className="console-empty">Compiling and executing your standalone program…</div>
            )}

            {!isBusy && !errorMessage && lastMode === null && (
              <div className="console-empty">
                <Terminal size={20} aria-hidden="true" />
                <p>Click <strong>RUN CODE</strong> to execute against your Custom Input, or <strong>SUBMIT CODE</strong> to evaluate hidden test cases.</p>
              </div>
            )}

            {!isBusy && lastMode === 'run' && lastRun && (
              <div className="output-stack">
                <div className="output-summary-bar">
                  <span className={verdictClass(lastRun.verdict)}>{lastRun.verdict}</span>
                  <span className="metric-inline">
                    <Clock size={12} aria-hidden="true" /> {formatDuration(lastRun.timeMs)}
                  </span>
                  <span className="metric-inline">
                    <Cpu size={12} aria-hidden="true" /> {formatMemory(lastRun.memoryKb)}
                  </span>
                  {lastRun.exitCode !== null && (
                    <span className="metric-inline">Exit: {lastRun.exitCode}</span>
                  )}
                </div>

                {lastRun.verdict === 'Compilation Error' ? (
                  <div className="output-block output-block--error">
                    <div className="output-block__label">Compilation Error</div>
                    <pre className="output-pre">{lastRun.compileOutput || 'Compilation failed.'}</pre>
                  </div>
                ) : (
                  <>
                    <div className="output-block">
                      <div className="output-block__label">
                        Standard Output (stdout){lastRun.truncated ? ' · truncated' : ''}
                      </div>
                      <pre className={`output-pre ${lastRun.stdout === '' ? 'is-empty' : ''}`}>
                        {lastRun.stdout === '' ? '(no output)' : lastRun.stdout}
                      </pre>
                    </div>

                    {lastRun.stderr && (
                      <div className="output-block output-block--error">
                        <div className="output-block__label">Standard Error (stderr)</div>
                        <pre className="output-pre">{lastRun.stderr}</pre>
                      </div>
                    )}

                    {lastRun.verdict !== 'Accepted' && lastRun.message && (
                      <div className="output-note">{lastRun.message}</div>
                    )}
                  </>
                )}
              </div>
            )}

            {!isBusy && lastMode === 'submit' && lastSubmission && (
              <div className="output-stack">
                <div
                  className={`submit-banner ${
                    lastSubmission.verdict === 'Accepted' ? 'is-accepted' : 'is-rejected'
                  }`}
                >
                  <div className="submit-banner__title">
                    {lastSubmission.verdict === 'Accepted' ? (
                      <CheckCircle2 size={18} aria-hidden="true" />
                    ) : (
                      <XCircle size={18} aria-hidden="true" />
                    )}
                    <strong>{lastSubmission.verdict}</strong>
                  </div>
                  <div className="submit-banner__stats">
                    <span>
                      Passed <strong>{lastSubmission.passedCount} / {lastSubmission.totalCount}</strong> hidden test cases
                    </span>
                    <span aria-hidden="true">·</span>
                    <span>Max Time: {formatDuration(lastSubmission.maxTimeMs)}</span>
                    <span aria-hidden="true">·</span>
                    <span>Max Mem: {formatMemory(lastSubmission.maxMemoryKb)}</span>
                  </div>
                </div>

                {lastSubmission.verdict === 'Compilation Error' && lastSubmission.compileOutput && (
                  <div className="output-block output-block--error">
                    <div className="output-block__label">Compilation Error</div>
                    <pre className="output-pre">{lastSubmission.compileOutput}</pre>
                  </div>
                )}

                {lastSubmission.caseResults.length > 0 && (
                  <div className="tc-table-wrap">
                    <table className="tc-table">
                      <thead>
                        <tr>
                          <th>Test Case</th>
                          <th>Verdict</th>
                          <th>CPU Time</th>
                          <th>Memory</th>
                          <th>Exit Code</th>
                        </tr>
                      </thead>
                      <tbody>
                        {lastSubmission.caseResults.map((c) => (
                          <tr key={c.caseNumber}>
                            <td>Hidden Case #{c.caseNumber}</td>
                            <td>
                              <span className={verdictClass(c.verdict)}>{c.verdict}</span>
                            </td>
                            <td className="mono-cell">{formatDuration(c.timeMs)}</td>
                            <td className="mono-cell">{formatMemory(c.memoryKb)}</td>
                            <td className="mono-cell">{c.exitCode ?? '—'}</td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}

                {lastSubmission.stderr && (
                  <div className="output-block output-block--error">
                    <div className="output-block__label">First Runtime Error (stderr)</div>
                    <pre className="output-pre">{lastSubmission.stderr}</pre>
                  </div>
                )}
              </div>
            )}
          </div>
        </div>

        {/* Compilation Error Panel */}
        <div
          role="tabpanel"
          aria-labelledby="console-tab-compile"
          hidden={activeTab !== 'compile'}
          tabIndex={activeTab === 'compile' ? 0 : undefined}
          className="console-tabpanel-slot"
        >
          <div className="console-tabpanel-inner console-scroll">
            {activeCompileOutput.trim() ? (
              <div className="output-block output-block--error">
                <div className="output-block__label">
                  <FileWarning size={13} aria-hidden="true" /> Compiler Diagnostics
                </div>
                <pre className="output-pre">{activeCompileOutput}</pre>
              </div>
            ) : (
              <div className="console-empty">
                <CheckCircle2 size={18} aria-hidden="true" />
                <p>No compilation errors or warnings reported for the latest execution.</p>
              </div>
            )}
          </div>
        </div>

        {/* Execution Details Panel */}
        <div
          role="tabpanel"
          aria-labelledby="console-tab-details"
          hidden={activeTab !== 'details'}
          tabIndex={activeTab === 'details' ? 0 : undefined}
          className="console-tabpanel-slot"
        >
          <div className="console-tabpanel-inner console-scroll">
            {lastMode === 'run' && lastRun ? (
              <dl className="details-grid">
                <div><dt>Mode</dt><dd>Custom Input Run</dd></div>
                <div><dt>Verdict</dt><dd>{lastRun.verdict}</dd></div>
                <div><dt>Language</dt><dd>{lastRun.language} (Judge0 ID {lastRun.languageId})</dd></div>
                <div><dt>CPU Time</dt><dd>{formatDuration(lastRun.timeMs)}</dd></div>
                <div><dt>Wall Time</dt><dd>{formatDuration(lastRun.wallTimeMs)}</dd></div>
                <div><dt>Compile Time</dt><dd>{formatDuration(lastRun.compileTimeMs)}</dd></div>
                <div><dt>Peak Memory</dt><dd>{formatMemory(lastRun.memoryKb)}</dd></div>
                <div><dt>Exit Code</dt><dd>{lastRun.exitCode ?? '—'}</dd></div>
                <div><dt>Time Limit</dt><dd>{(lastRun.timeLimitMs / 1000).toFixed(1)} s</dd></div>
                <div><dt>Memory Limit</dt><dd>{formatMemory(lastRun.memoryLimitKb)}</dd></div>
                <div><dt>Engine</dt><dd>{lastRun.engineMode}</dd></div>
                <div><dt>Isolation</dt><dd>{lastRun.isolationMode}</dd></div>
              </dl>
            ) : lastMode === 'submit' && lastSubmission ? (
              <dl className="details-grid">
                <div><dt>Mode</dt><dd>Hidden Test Case Submission</dd></div>
                <div><dt>Verdict</dt><dd>{lastSubmission.verdict}</dd></div>
                <div><dt>Passed Cases</dt><dd>{lastSubmission.passedCount} / {lastSubmission.totalCount}</dd></div>
                <div><dt>Language</dt><dd>{lastSubmission.language} (Judge0 ID {lastSubmission.languageId})</dd></div>
                <div><dt>Compile Time</dt><dd>{formatDuration(lastSubmission.compileTimeMs)}</dd></div>
                <div><dt>Max Case Time</dt><dd>{formatDuration(lastSubmission.maxTimeMs)}</dd></div>
                <div><dt>Total Case Time</dt><dd>{formatDuration(lastSubmission.totalTimeMs)}</dd></div>
                <div><dt>Peak Memory</dt><dd>{formatMemory(lastSubmission.maxMemoryKb)}</dd></div>
                <div><dt>Compilation Reused</dt><dd>{lastSubmission.reusedCompilation ? 'Yes (compile once)' : 'No'}</dd></div>
                <div><dt>Engine</dt><dd>{lastSubmission.engineMode}</dd></div>
                <div><dt>Isolation</dt><dd>{lastSubmission.isolationMode}</dd></div>
                <div><dt>Submission ID</dt><dd className="mono-cell">{lastSubmission.submissionId}</dd></div>
              </dl>
            ) : (
              <div className="console-empty">
                <p>Run or submit code to inspect runtime, memory usage, compiler timings, and sandbox details.</p>
              </div>
            )}
          </div>
        </div>
      </div>
    </section>
  );
}
