import { useCallback, useEffect, useRef, useState } from 'react';
import type { PointerEvent as ReactPointerEvent, KeyboardEvent as ReactKeyboardEvent } from 'react';

interface Options {
  axis: 'horizontal' | 'vertical';
  initialPercent: number;
  minPercent: number;
  maxPercent: number;
  storageKey: string;
}

export function useResizableSplit({
  axis,
  initialPercent,
  minPercent,
  maxPercent,
  storageKey,
}: Options) {
  const containerRef = useRef<HTMLDivElement | null>(null);
  const [percent, setPercent] = useState<number>(() => {
    try {
      const saved = window.localStorage.getItem(storageKey);
      if (saved) {
        const n = Number(saved);
        if (Number.isFinite(n) && n >= minPercent && n <= maxPercent) return n;
      }
    } catch {
      // Ignore storage access errors
    }
    return initialPercent;
  });
  const [dragging, setDragging] = useState(false);

  const clamp = useCallback(
    (value: number) => Math.max(minPercent, Math.min(maxPercent, value)),
    [minPercent, maxPercent]
  );

  useEffect(() => {
    try {
      window.localStorage.setItem(storageKey, String(percent));
    } catch {
      // Ignore storage access errors
    }
  }, [storageKey, percent]);

  const onPointerDown = useCallback(
    (e: ReactPointerEvent<HTMLDivElement>) => {
      e.preventDefault();
      const target = e.currentTarget;
      target.setPointerCapture(e.pointerId);
      setDragging(true);

      const handleMove = (ev: PointerEvent) => {
        const rect = containerRef.current?.getBoundingClientRect();
        if (!rect) return;
        const raw =
          axis === 'horizontal'
            ? ((ev.clientX - rect.left) / rect.width) * 100
            : ((ev.clientY - rect.top) / rect.height) * 100;
        setPercent(clamp(raw));
      };

      const handleUp = (ev: PointerEvent) => {
        setDragging(false);
        try {
          target.releasePointerCapture(ev.pointerId);
        } catch {
          // Ignore
        }
        window.removeEventListener('pointermove', handleMove);
        window.removeEventListener('pointerup', handleUp);
      };

      window.addEventListener('pointermove', handleMove);
      window.addEventListener('pointerup', handleUp);
    },
    [axis, clamp]
  );

  const onKeyDown = useCallback(
    (e: ReactKeyboardEvent<HTMLDivElement>) => {
      const decKey = axis === 'horizontal' ? 'ArrowLeft' : 'ArrowUp';
      const incKey = axis === 'horizontal' ? 'ArrowRight' : 'ArrowDown';
      const step = e.shiftKey ? 8 : 2;
      if (e.key === decKey) {
        e.preventDefault();
        setPercent((p) => clamp(p - step));
      } else if (e.key === incKey) {
        e.preventDefault();
        setPercent((p) => clamp(p + step));
      } else if (e.key === 'Home') {
        e.preventDefault();
        setPercent(minPercent);
      } else if (e.key === 'End') {
        e.preventDefault();
        setPercent(maxPercent);
      }
    },
    [axis, clamp, minPercent, maxPercent]
  );

  return { containerRef, percent, dragging, onPointerDown, onKeyDown };
}
