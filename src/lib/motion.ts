// Motion presets. Copy into src/lib/motion.ts.
// Install: npm i motion   Import from "motion/react".
// Wrap the app once:  <MotionConfig reducedMotion="user"> ... </MotionConfig>
// so transform and layout animations are skipped for users who prefer reduced motion.

export const duration = { fast: 0.12, base: 0.2, slow: 0.32, page: 0.45 } as const;

export const ease = {
  standard: [0.2, 0, 0, 1],
  emphasized: [0.05, 0.7, 0.1, 1],
  exit: [0.3, 0, 0.8, 0.15],
} as const;

export const spring = {
  snappy: { type: "spring", stiffness: 520, damping: 38, mass: 0.8 }, // drag and drop
  gentle: { type: "spring", stiffness: 220, damping: 26 },            // drawers, dialogs
} as const;

export const fadeUp = {
  initial: { opacity: 0, y: 8 },
  animate: { opacity: 1, y: 0, transition: { duration: duration.base, ease: ease.emphasized } },
  exit: { opacity: 0, y: 4, transition: { duration: duration.fast, ease: ease.exit } },
};

export const drawerRight = {
  initial: { x: 32, opacity: 0 },
  animate: { x: 0, opacity: 1, transition: spring.gentle },
  exit: { x: 24, opacity: 0, transition: { duration: duration.fast, ease: ease.exit } },
};

// Stagger only the first screenful of a list so long lists never feel slow.
export const staggerDelay = (index: number, max = 8, step = 0.03) => Math.min(index, max) * step;
