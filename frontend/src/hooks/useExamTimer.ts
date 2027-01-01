import { useEffect, useState } from 'react';

export function useExamTimer(endsAtIso: string | null, status: string | undefined, onExpire?: () => void) {
  const [remainingSeconds, setRemainingSeconds] = useState<number>(0);

  useEffect(() => {
    if (!endsAtIso || status !== 'ACTIVE') {
      setRemainingSeconds(0);
      return;
    }
    const endMs = new Date(endsAtIso).getTime();
    let expiredFired = false;

    const tick = () => {
      const rem = Math.max(0, Math.floor((endMs - Date.now()) / 1000));
      setRemainingSeconds(rem);
      if (rem === 0 && !expiredFired) {
        expiredFired = true;
        onExpire?.();
      }
    };

    tick();
    const id = window.setInterval(tick, 1000);
    return () => window.clearInterval(id);
  }, [endsAtIso, status, onExpire]);

  return remainingSeconds;
}
