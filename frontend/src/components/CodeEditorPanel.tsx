import Editor from '@monaco-editor/react';
import { Play, Send, Trash2, Loader2, Shield, Minus, Plus } from 'lucide-react';
import { useRef } from 'react';
import type { LanguageKey, LanguageOption } from '../types/api';

interface Props {
  languages: LanguageOption[];
  selectedLanguage: LanguageKey;
  onSelectLanguage: (key: LanguageKey) => void;
  sourceCode: string;
  onChangeSourceCode: (value: string) => void;
  fontSize: number;
  onChangeFontSize: (size: number) => void;
  strictExamMode: boolean;
  onToggleStrictExamMode: () => void;
  saveState: 'blank' | 'saving' | 'saved';
  theme: 'light' | 'dark';
  isRunning: boolean;
  isSubmitting: boolean;
  examActive: boolean;
  onRunCode: () => void;
  onSubmitCode: () => void;
  onClearCode: () => void;
}

export function CodeEditorPanel({
  languages,
  selectedLanguage,
  onSelectLanguage,
  sourceCode,
  onChangeSourceCode,
  fontSize,
  onChangeFontSize,
  strictExamMode,
  onToggleStrictExamMode,
  saveState,
  theme,
  isRunning,
  isSubmitting,
  examActive,
  onRunCode,
  onSubmitCode,
  onClearCode,
}: Props) {
  const clearDialogRef = useRef<HTMLDialogElement | null>(null);
  const currentLang = languages.find((l) => l.key === selectedLanguage) ?? languages[0];
  const busy = isRunning || isSubmitting;

  const handleClearClick = () => {
    if (!sourceCode) return;
    clearDialogRef.current?.showModal();
  };

  const confirmClear = () => {
    onClearCode();
    clearDialogRef.current?.close();
  };

  return (
    <section className="editor-panel" aria-label="Code editor workspace">
      <div className="editor-toolbar" role="toolbar" aria-label="Editor settings">
        <div className="editor-toolbar__left">
          <label className="lang-label" htmlFor="language-selector">
            Language
          </label>
          <select
            id="language-selector"
            className="lang-select"
            value={selectedLanguage}
            onChange={(e) => onSelectLanguage(e.target.value as LanguageKey)}
          >
            {languages.map((lang) => (
              <option key={lang.key} value={lang.key}>
                {lang.name}
              </option>
            ))}
          </select>

          <span className={`draft-badge draft-badge--${saveState}`}>
            {saveState === 'blank' ? 'Empty Editor · No Boilerplate' : saveState === 'saving' ? 'Saving…' : 'Draft Saved'}
          </span>
        </div>

        <div className="editor-toolbar__right" role="group" aria-label="Editor options">
          <button
            type="button"
            className={`toolbar-toggle ${strictExamMode ? 'is-on' : ''}`}
            aria-pressed={strictExamMode}
            onClick={onToggleStrictExamMode}
            title="Disable autocomplete suggestions to closely match strict TCS NQT exam mode"
          >
            <Shield size={13} aria-hidden="true" />
            <span>Strict Mode</span>
          </button>

          <span className="toolbar-sep" role="separator" aria-orientation="vertical" />

          <div className="font-controls" role="group" aria-label="Font size">
            <button
              type="button"
              className="toolbar-icon-btn"
              onClick={() => onChangeFontSize(Math.max(12, fontSize - 1))}
              aria-label="Decrease font size"
              title="Decrease font size"
            >
              <Minus size={13} aria-hidden="true" />
            </button>
            <span className="font-size-val">{fontSize}px</span>
            <button
              type="button"
              className="toolbar-icon-btn"
              onClick={() => onChangeFontSize(Math.min(22, fontSize + 1))}
              aria-label="Increase font size"
              title="Increase font size"
            >
              <Plus size={13} aria-hidden="true" />
            </button>
          </div>

          <button
            type="button"
            className="toolbar-icon-btn toolbar-icon-btn--danger"
            onClick={handleClearClick}
            disabled={!sourceCode}
            aria-label="Clear code editor"
            title="Clear current language editor"
          >
            <Trash2 size={14} aria-hidden="true" />
          </button>
        </div>
      </div>

      <div className="editor-canvas">
        <Editor
          path={`solution-${selectedLanguage}${currentLang?.extension ?? ''}`}
          language={currentLang?.monaco ?? selectedLanguage}
          value={sourceCode}
          onChange={(val) => onChangeSourceCode(val ?? '')}
          theme={theme === 'dark' ? 'vs-dark' : 'vs'}
          options={{
            fontSize,
            fontFamily: "'JetBrains Mono', 'Fira Code', 'SF Mono', Menlo, Monaco, Consolas, monospace",
            lineNumbers: 'on',
            minimap: { enabled: false },
            scrollBeyondLastLine: false,
            automaticLayout: true,
            tabSize: selectedLanguage === 'python' ? 4 : 4,
            insertSpaces: true,
            autoIndent: 'full',
            matchBrackets: 'always',
            wordWrap: 'off',
            padding: { top: 12, bottom: 12 },
            renderWhitespace: 'selection',
            quickSuggestions: !strictExamMode,
            suggestOnTriggerCharacters: !strictExamMode,
            parameterHints: { enabled: !strictExamMode },
            wordBasedSuggestions: strictExamMode ? 'off' : 'matchingDocuments',
            inlineSuggest: { enabled: false },
            bracketPairColorization: { enabled: true },
            smoothScrolling: true,
            contextmenu: true,
          }}
        />
      </div>

      <div className="editor-action-bar">
        <div className="editor-action-bar__meta">
          <span className="file-pill">
            {selectedLanguage === 'java' ? 'Main.java' : `solution${currentLang?.extension ?? ''}`}
          </span>
          <span className="shortcut-hint">Ctrl/⌘+Enter: Run · Ctrl/⌘+Shift+Enter: Submit</span>
        </div>

        <div className="editor-action-bar__buttons">
          <button
            type="button"
            className="btn-run"
            onClick={onRunCode}
            disabled={busy}
          >
            {isRunning ? <Loader2 size={15} className="spin" aria-hidden="true" /> : <Play size={14} aria-hidden="true" />}
            <span>{isRunning ? 'Running…' : 'RUN CODE'}</span>
          </button>

          <button
            type="button"
            className="btn-submit"
            onClick={onSubmitCode}
            disabled={busy || !examActive}
            title={!examActive ? 'Exam session has ended' : 'Compile and evaluate against hidden test cases'}
          >
            {isSubmitting ? <Loader2 size={15} className="spin" aria-hidden="true" /> : <Send size={14} aria-hidden="true" />}
            <span>{isSubmitting ? 'Evaluating…' : 'SUBMIT CODE'}</span>
          </button>
        </div>
      </div>

      <dialog ref={clearDialogRef} className="nqt-dialog" aria-labelledby="clear-dialog-title">
        <h3 id="clear-dialog-title">Clear {currentLang?.name} editor?</h3>
        <p>
          This removes all code you wrote for <strong>{currentLang?.name}</strong> on this question. Code saved for
          other languages will remain untouched.
        </p>
        <div className="nqt-dialog__actions">
          <button type="button" className="btn-secondary" onClick={() => clearDialogRef.current?.close()}>
            Cancel
          </button>
          <button type="button" className="btn-danger" onClick={confirmClear}>
            Clear Editor
          </button>
        </div>
      </dialog>
    </section>
  );
}
