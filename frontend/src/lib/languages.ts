import type { LanguageOption } from '../types/api';

/**
 * Fallback language metadata. Notice there is intentionally NO starter code,
 * NO boilerplate template, NO Main class, NO imports, and NO comments here.
 */
export const DEFAULT_LANGUAGES: LanguageOption[] = [
  { key: 'java', id: 91, name: 'Java 21', monaco: 'java', extension: '.java' },
  { key: 'python', id: 71, name: 'Python 3', monaco: 'python', extension: '.py' },
  { key: 'cpp', id: 54, name: 'C++17', monaco: 'cpp', extension: '.cpp' },
];

export function formatMemory(kb: number): string {
  if (!kb || kb <= 0) return '—';
  if (kb < 1024) return `${kb} KB`;
  return `${(kb / 1024).toFixed(2)} MB`;
}

export function formatDuration(ms: number): string {
  if (!ms || ms < 0) return '0 ms';
  if (ms < 1000) return `${ms.toFixed(1)} ms`;
  return `${(ms / 1000).toFixed(3)} s`;
}

export function formatClock(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(totalSeconds));
  const hrs = Math.floor(safe / 3600);
  const mins = Math.floor((safe % 3600) / 60);
  const secs = safe % 60;
  const pad = (n: number) => String(n).padStart(2, '0');
  return `${pad(hrs)}:${pad(mins)}:${pad(secs)}`;
}
