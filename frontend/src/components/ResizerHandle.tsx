import type { KeyboardEvent as ReactKeyboardEvent, PointerEvent as ReactPointerEvent } from 'react';

interface Props {
  orientation: 'vertical' | 'horizontal';
  label: string;
  valueNow: number;
  valueMin: number;
  valueMax: number;
  dragging: boolean;
  onPointerDown: (e: ReactPointerEvent<HTMLDivElement>) => void;
  onKeyDown: (e: ReactKeyboardEvent<HTMLDivElement>) => void;
}

export function ResizerHandle({
  orientation,
  label,
  valueNow,
  valueMin,
  valueMax,
  dragging,
  onPointerDown,
  onKeyDown,
}: Props) {
  return (
    <div
      role="separator"
      tabIndex={0}
      aria-orientation={orientation}
      aria-label={label}
      aria-valuenow={Math.round(valueNow)}
      aria-valuemin={Math.round(valueMin)}
      aria-valuemax={Math.round(valueMax)}
      className={`resizer resizer--${orientation} ${dragging ? 'is-dragging' : ''}`}
      onPointerDown={onPointerDown}
      onKeyDown={onKeyDown}
    >
      <span className="resizer__grip" aria-hidden="true" />
    </div>
  );
}
