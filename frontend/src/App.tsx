import { useCallback, useEffect, useRef, useState } from 'react';
import { api } from './api/client';
import { CodeEditorPanel } from './components/CodeEditorPanel';
import { ConsoleBottomPanel, type ConsoleTab } from './components/ConsoleBottomPanel';
import { ExamHeader } from './components/ExamHeader';
import { ExamSummaryModal } from './components/ExamSummaryModal';
import { ProblemPanel } from './components/ProblemPanel';
import { QuestionBankModal } from './components/QuestionBankModal';
import { ResizerHandle } from './components/ResizerHandle';
import { useExamTimer } from './hooks/useExamTimer';
import { useResizableSplit } from './hooks/useResizableSplit';
import { DEFAULT_LANGUAGES } from './lib/languages';
import type {
  EngineHealth,
  ExamSession,
  ExecuteResponse,
  LanguageKey,
  LanguageOption,
  QuestionDetail,
  QuestionSummary,
  SubmissionResponse,
} from './types/api';

const SESSION_STORAGE_KEY = 'tcs_nqt_exam_session_id';
const THEME_STORAGE_KEY = 'tcs_nqt_theme';
const FONT_STORAGE_KEY = 'tcs_nqt_font_size';

function bufferKey(questionId: number, language: LanguageKey): string {
  return `${questionId}:${language}`;
}

export function App() {
  const [languages, setLanguages] = useState<LanguageOption[]>(DEFAULT_LANGUAGES);
  const [engineHealth, setEngineHealth] = useState<EngineHealth | null>(null);
  const [questions, setQuestions] = useState<QuestionSummary[]>([]);
  const [selectedQuestionId, setSelectedQuestionId] = useState<number | null>(null);
  const [questionDetail, setQuestionDetail] = useState<QuestionDetail | null>(null);
  const [session, setSession] = useState<ExamSession | null>(null);

  const [selectedLanguage, setSelectedLanguage] = useState<LanguageKey>('java');
  // Strictly keyed by `${questionId}:${language}`. Missing keys ALWAYS render as "" (empty editor, NO boilerplate).
  const [codeBuffers, setCodeBuffers] = useState<Record<string, string>>({});
  const [customInputs, setCustomInputs] = useState<Record<number, string>>({});
  const [saveStates, setSaveStates] = useState<Record<string, 'blank' | 'saving' | 'saved'>>({});

  const [consoleTab, setConsoleTab] = useState<ConsoleTab>('input');
  const [lastRun, setLastRun] = useState<ExecuteResponse | null>(null);
  const [lastSubmission, setLastSubmission] = useState<SubmissionResponse | null>(null);
  const [lastMode, setLastMode] = useState<'run' | 'submit' | null>(null);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [isRunning, setIsRunning] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [bootError, setBootError] = useState<string | null>(null);
  const [summaryOpen, setSummaryOpen] = useState(false);
  const [bankOpen, setBankOpen] = useState(false);
  const [isFinishing, setIsFinishing] = useState(false);
  const [liveMessage, setLiveMessage] = useState('');

  const [theme, setTheme] = useState<'light' | 'dark'>(() => {
    try {
      return window.localStorage.getItem(THEME_STORAGE_KEY) === 'dark' ? 'dark' : 'light';
    } catch {
      return 'light';
    }
  });
  const [fontSize, setFontSize] = useState<number>(() => {
    try {
      const saved = Number(window.localStorage.getItem(FONT_STORAGE_KEY));
      return Number.isFinite(saved) && saved >= 12 && saved <= 22 ? saved : 14;
    } catch {
      return 14;
    }
  });
  const [strictExamMode, setStrictExamMode] = useState(true);

  const horizontalSplit = useResizableSplit({
    axis: 'horizontal',
    initialPercent: 42,
    minPercent: 26,
    maxPercent: 62,
    storageKey: 'tcs_nqt_split_h',
  });
  const verticalSplit = useResizableSplit({
    axis: 'vertical',
    initialPercent: 60,
    minPercent: 32,
    maxPercent: 80,
    storageKey: 'tcs_nqt_split_v',
  });

  const draftTimersRef = useRef<Record<string, number>>({});

  const announce = useCallback((msg: string) => {
    setLiveMessage('');
    window.setTimeout(() => setLiveMessage(msg), 20);
  }, []);

  useEffect(() => {
    document.documentElement.dataset.theme = theme;
    try {
      window.localStorage.setItem(THEME_STORAGE_KEY, theme);
    } catch {
      // Ignore
    }
  }, [theme]);

  useEffect(() => {
    try {
      window.localStorage.setItem(FONT_STORAGE_KEY, String(fontSize));
    } catch {
      // Ignore
    }
  }, [fontSize]);

  const hydrateSession = useCallback(async (existingId?: string | null) => {
    let activeSession: ExamSession | null = null;
    if (existingId) {
      try {
        activeSession = await api.getExamSession(existingId);
      } catch {
        activeSession = null;
      }
    }
    if (!activeSession) {
      activeSession = await api.createExamSession({
        candidateName: 'Candidate',
        title: 'TCS NQT Coding Assessment',
        durationMinutes: 90,
      });
    }
    try {
      window.localStorage.setItem(SESSION_STORAGE_KEY, activeSession.id);
    } catch {
      // Ignore
    }
    setSession(activeSession);

    try {
      const drafts = await api.getDrafts(activeSession.id);
      const nextBuffers: Record<string, string> = {};
      const nextSaves: Record<string, 'blank' | 'saving' | 'saved'> = {};
      for (const d of drafts) {
        const key = bufferKey(d.questionId, d.language);
        nextBuffers[key] = d.sourceCode;
        nextSaves[key] = d.sourceCode.length > 0 ? 'saved' : 'blank';
      }
      setCodeBuffers(nextBuffers);
      setSaveStates(nextSaves);
    } catch {
      // Ignore if drafts fail to load
    }
  }, []);

  // Initial load: languages, questions, engine health, and active exam session
  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const [langs, qs] = await Promise.all([api.getLanguages(), api.getQuestions()]);
        if (cancelled) return;
        if (langs.length > 0) setLanguages(langs);
        setQuestions(qs);
        if (qs.length > 0) {
          setSelectedQuestionId(qs[0].id);
        }
        const savedSessionId = (() => {
          try {
            return window.localStorage.getItem(SESSION_STORAGE_KEY);
          } catch {
            return null;
          }
        })();
        await hydrateSession(savedSessionId);
      } catch (err) {
        if (!cancelled) {
          setBootError(err instanceof Error ? err.message : 'Unable to connect to the backend API.');
        }
      }
    })();

    const pollHealth = () => {
      api.getEngineHealth().then((h) => {
        if (!cancelled) setEngineHealth(h);
      }).catch(() => {
        if (!cancelled) setEngineHealth({ mode: 'unknown', engine: { status: 'DOWN' } });
      });
    };
    pollHealth();
    const healthId = window.setInterval(pollHealth, 15000);
    return () => {
      cancelled = true;
      window.clearInterval(healthId);
    };
  }, [hydrateSession]);

  // Load full problem statement when question changes
  useEffect(() => {
    if (selectedQuestionId === null) return;
    let cancelled = false;
    api.getQuestion(selectedQuestionId)
      .then((detail) => {
        if (!cancelled) setQuestionDetail(detail);
      })
      .catch((err) => {
        if (!cancelled) setErrorMessage(err instanceof Error ? err.message : 'Failed to load question.');
      });
    setLastRun(null);
    setLastSubmission(null);
    setLastMode(null);
    setErrorMessage(null);
    setConsoleTab('input');
    return () => {
      cancelled = true;
    };
  }, [selectedQuestionId]);

  const handleTimerExpire = useCallback(() => {
    if (!session || session.status !== 'ACTIVE') return;
    api.getExamSession(session.id).then(setSession).catch(() => {});
    setSummaryOpen(true);
    announce('Examination time has expired.');
  }, [session, announce]);

  const remainingSeconds = useExamTimer(session?.endsAt ?? null, session?.status, handleTimerExpire);

  const currentCodeKey =
    selectedQuestionId !== null ? bufferKey(selectedQuestionId, selectedLanguage) : '';
  // ALWAYS default to "" — never auto-insert boilerplate or templates!
  const currentSourceCode = currentCodeKey ? (codeBuffers[currentCodeKey] ?? '') : '';
  const currentSaveState: 'blank' | 'saving' | 'saved' = !currentSourceCode
    ? 'blank'
    : (saveStates[currentCodeKey] ?? 'saved');
  const currentCustomInput =
    selectedQuestionId !== null ? (customInputs[selectedQuestionId] ?? '') : '';

  const persistDraftDebounced = useCallback(
    (sessId: string, qId: number, lang: LanguageKey, value: string) => {
      const key = bufferKey(qId, lang);
      if (draftTimersRef.current[key]) {
        window.clearTimeout(draftTimersRef.current[key]);
      }
      setSaveStates((prev) => ({ ...prev, [key]: value.length === 0 ? 'blank' : 'saving' }));
      draftTimersRef.current[key] = window.setTimeout(() => {
        api
          .saveDraft(sessId, { questionId: qId, language: lang, sourceCode: value })
          .then(() => {
            setSaveStates((prev) => ({ ...prev, [key]: value.length === 0 ? 'blank' : 'saved' }));
          })
          .catch(() => {
            setSaveStates((prev) => ({ ...prev, [key]: value.length === 0 ? 'blank' : 'saved' }));
          });
      }, 450);
    },
    []
  );

  const handleChangeSourceCode = useCallback(
    (value: string) => {
      if (selectedQuestionId === null) return;
      const key = bufferKey(selectedQuestionId, selectedLanguage);
      setCodeBuffers((prev) => ({ ...prev, [key]: value }));
      if (session) {
        persistDraftDebounced(session.id, selectedQuestionId, selectedLanguage, value);
      }
    },
    [selectedQuestionId, selectedLanguage, session, persistDraftDebounced]
  );

  const handleClearCode = useCallback(() => {
    if (selectedQuestionId === null) return;
    handleChangeSourceCode('');
    announce(`Cleared ${selectedLanguage} editor`);
  }, [selectedQuestionId, selectedLanguage, handleChangeSourceCode, announce]);

  const handleLoadSampleInput = useCallback(
    (sample: string) => {
      if (selectedQuestionId === null) return;
      setCustomInputs((prev) => ({ ...prev, [selectedQuestionId]: sample }));
      setConsoleTab('input');
      announce('Sample input loaded into Custom Input panel');
    },
    [selectedQuestionId, announce]
  );

  const handleRunCode = useCallback(async () => {
    if (selectedQuestionId === null || isRunning || isSubmitting) return;
    if (!currentSourceCode.trim()) {
      setErrorMessage('Code editor is empty. Write your complete program before clicking Run Code.');
      setConsoleTab('output');
      return;
    }
    setIsRunning(true);
    setErrorMessage(null);
    try {
      const result = await api.runCode({
        questionId: selectedQuestionId,
        sessionId: session?.id,
        language: selectedLanguage,
        sourceCode: currentSourceCode,
        customInput: currentCustomInput,
      });
      setLastRun(result);
      setLastMode('run');
      if (result.verdict === 'Compilation Error') {
        setConsoleTab('compile');
        announce('Compilation error. Switched to Compilation Error tab.');
      } else {
        setConsoleTab('output');
        announce(`Run finished with verdict: ${result.verdict}`);
      }
    } catch (err) {
      setErrorMessage(err instanceof Error ? err.message : 'Execution request failed.');
      setConsoleTab('output');
    } finally {
      setIsRunning(false);
    }
  }, [selectedQuestionId, isRunning, isSubmitting, currentSourceCode, session?.id, selectedLanguage, currentCustomInput, announce]);

  const handleSubmitCode = useCallback(async () => {
    if (selectedQuestionId === null || isRunning || isSubmitting) return;
    if (session && session.status !== 'ACTIVE') {
      setErrorMessage(`Exam session has already ended (${session.status}).`);
      setConsoleTab('output');
      return;
    }
    if (!currentSourceCode.trim()) {
      setErrorMessage('Code editor is empty. Write your complete program before clicking Submit Code.');
      setConsoleTab('output');
      return;
    }
    setIsSubmitting(true);
    setErrorMessage(null);
    try {
      const result = await api.submitCode({
        questionId: selectedQuestionId,
        sessionId: session?.id,
        language: selectedLanguage,
        sourceCode: currentSourceCode,
      });
      setLastSubmission(result);
      setLastMode('submit');
      if (result.verdict === 'Compilation Error') {
        setConsoleTab('compile');
        announce('Submission compilation error.');
      } else {
        setConsoleTab('output');
        announce(`Submission verdict: ${result.verdict}. Passed ${result.passedCount} of ${result.totalCount} test cases.`);
      }
      if (session) {
        api.getExamSession(session.id).then(setSession).catch(() => {});
      }
    } catch (err) {
      setErrorMessage(err instanceof Error ? err.message : 'Submission request failed.');
      setConsoleTab('output');
    } finally {
      setIsSubmitting(false);
    }
  }, [selectedQuestionId, isRunning, isSubmitting, currentSourceCode, session, selectedLanguage, announce]);

  // Global keyboard shortcuts: Ctrl/Cmd+Enter Run, Ctrl/Cmd+Shift+Enter Submit
  useEffect(() => {
    const onKeyDown = (e: KeyboardEvent) => {
      if ((e.metaKey || e.ctrlKey) && e.key === 'Enter') {
        e.preventDefault();
        if (e.shiftKey) {
          void handleSubmitCode();
        } else {
          void handleRunCode();
        }
      }
    };
    window.addEventListener('keydown', onKeyDown, true);
    return () => window.removeEventListener('keydown', onKeyDown, true);
  }, [handleRunCode, handleSubmitCode]);

  const handleConfirmFinish = useCallback(async () => {
    if (!session) return;
    setIsFinishing(true);
    try {
      const updated = await api.finishExamSession(session.id);
      setSession(updated);
      announce(`Exam submitted. Total score: ${updated.totalScore} of ${updated.maxScore}`);
    } catch (err) {
      setErrorMessage(err instanceof Error ? err.message : 'Could not finish exam.');
    } finally {
      setIsFinishing(false);
    }
  }, [session, announce]);

  const handleStartNewExam = useCallback(async () => {
    setSummaryOpen(false);
    setCodeBuffers({});
    setCustomInputs({});
    setSaveStates({});
    setLastRun(null);
    setLastSubmission(null);
    setLastMode(null);
    setErrorMessage(null);
    await hydrateSession(null);
    if (questions.length > 0) setSelectedQuestionId(questions[0].id);
    announce('Started a new timed examination session.');
  }, [hydrateSession, questions, announce]);

  const currentIdx = questions.findIndex((q) => q.id === selectedQuestionId);
  const currentStatus = session?.questionStatuses.find((s) => s.questionId === selectedQuestionId);

  if (bootError) {
    return (
      <main className="boot-error">
        <div className="boot-error__card">
          <h1>Unable to Connect</h1>
          <p>{bootError}</p>
          <p className="boot-error__hint">
            Ensure PostgreSQL, the isolated execution engine (port 2358), and Spring Boot (port 8088) are running.
          </p>
          <button type="button" className="btn-run" onClick={() => window.location.reload()}>
            Retry Connection
          </button>
        </div>
      </main>
    );
  }

  return (
    <div className="exam-shell">
      <ExamHeader
        title={session?.title ?? 'TCS NQT Coding Assessment'}
        candidateName={session?.candidateName ?? 'Candidate'}
        remainingSeconds={remainingSeconds}
        examStatus={session?.status ?? 'ACTIVE'}
        questions={questions}
        questionStatuses={session?.questionStatuses ?? []}
        selectedQuestionId={selectedQuestionId}
        onSelectQuestion={setSelectedQuestionId}
        onOpenBankDialog={() => setBankOpen(true)}
        onOpenFinishDialog={() => setSummaryOpen(true)}
        theme={theme}
        onToggleTheme={() => setTheme((t) => (t === 'light' ? 'dark' : 'light'))}
        engineHealth={engineHealth}
      />

      <main
        ref={horizontalSplit.containerRef}
        className={`workspace-grid ${horizontalSplit.dragging || verticalSplit.dragging ? 'is-resizing' : ''}`}
        style={{
          gridTemplateColumns: `minmax(280px, ${horizontalSplit.percent}%) 6px minmax(0, 1fr)`,
        }}
      >
        <ProblemPanel
          question={questionDetail}
          questionStatus={currentStatus}
          totalQuestions={questions.length}
          hasPrev={currentIdx > 0}
          hasNext={currentIdx >= 0 && currentIdx < questions.length - 1}
          onPrev={() => currentIdx > 0 && setSelectedQuestionId(questions[currentIdx - 1].id)}
          onNext={() =>
            currentIdx >= 0 &&
            currentIdx < questions.length - 1 &&
            setSelectedQuestionId(questions[currentIdx + 1].id)
          }
          onLoadSampleInput={handleLoadSampleInput}
          onAnnounce={announce}
        />

        <ResizerHandle
          orientation="vertical"
          label="Resize problem statement and code editor panels"
          valueNow={horizontalSplit.percent}
          valueMin={26}
          valueMax={62}
          dragging={horizontalSplit.dragging}
          onPointerDown={horizontalSplit.onPointerDown}
          onKeyDown={horizontalSplit.onKeyDown}
        />

        <div
          ref={verticalSplit.containerRef}
          className="right-pane-grid"
          style={{
            gridTemplateRows: `minmax(220px, ${verticalSplit.percent}%) 6px minmax(150px, 1fr)`,
          }}
        >
          <CodeEditorPanel
            languages={languages}
            selectedLanguage={selectedLanguage}
            onSelectLanguage={setSelectedLanguage}
            sourceCode={currentSourceCode}
            onChangeSourceCode={handleChangeSourceCode}
            fontSize={fontSize}
            onChangeFontSize={setFontSize}
            strictExamMode={strictExamMode}
            onToggleStrictExamMode={() => setStrictExamMode((v) => !v)}
            saveState={currentSaveState}
            theme={theme}
            isRunning={isRunning}
            isSubmitting={isSubmitting}
            examActive={(session?.status ?? 'ACTIVE') === 'ACTIVE'}
            onRunCode={() => void handleRunCode()}
            onSubmitCode={() => void handleSubmitCode()}
            onClearCode={handleClearCode}
          />

          <ResizerHandle
            orientation="horizontal"
            label="Resize code editor and console panels"
            valueNow={verticalSplit.percent}
            valueMin={32}
            valueMax={80}
            dragging={verticalSplit.dragging}
            onPointerDown={verticalSplit.onPointerDown}
            onKeyDown={verticalSplit.onKeyDown}
          />

          <ConsoleBottomPanel
            activeTab={consoleTab}
            onSelectTab={setConsoleTab}
            customInput={currentCustomInput}
            onChangeCustomInput={(val) => {
              if (selectedQuestionId === null) return;
              setCustomInputs((prev) => ({ ...prev, [selectedQuestionId]: val }));
            }}
            sampleInput={questionDetail?.sampleInput ?? ''}
            lastRun={lastRun}
            lastSubmission={lastSubmission}
            lastMode={lastMode}
            errorMessage={errorMessage}
            isBusy={isRunning || isSubmitting}
          />
        </div>
      </main>

      <QuestionBankModal
        open={bankOpen}
        questions={questions}
        questionStatuses={session?.questionStatuses ?? []}
        selectedQuestionId={selectedQuestionId}
        onSelectQuestion={setSelectedQuestionId}
        onClose={() => setBankOpen(false)}
      />

      <ExamSummaryModal
        open={summaryOpen}
        session={session}
        onClose={() => setSummaryOpen(false)}
        onConfirmFinish={() => void handleConfirmFinish()}
        onStartNewExam={() => void handleStartNewExam()}
        isFinishing={isFinishing}
      />

      <p className="sr-only" role="status" aria-live="polite">
        {liveMessage}
      </p>
    </div>
  );
}
export default App;
