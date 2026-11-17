#!/usr/bin/env bash
# Scaffolds the Next.js app into this repo without clobbering existing files.
# Run once from the repo root. Flags change over time: check `npx create-next-app --help`.
set -euo pipefail

if [ -f package.json ]; then
  echo "package.json exists; app already scaffolded."
  exit 0
fi

npx create-next-app@latest .tmp-app \
  --ts --tailwind --eslint --app --src-dir --import-alias "@/*" --use-npm --yes

# Merge without overwriting our files (README, .gitignore, etc.)
cp -rn .tmp-app/. .
rm -rf .tmp-app

npm install motion zod drizzle-orm postgres next-auth@beta cmdk lucide-react date-fns
npm install -D drizzle-kit vitest @vitest/coverage-v8 @playwright/test @axe-core/playwright \
  prettier husky lint-staged @commitlint/cli @commitlint/config-conventional

npx shadcn@latest init

# Handy scripts
npm pkg set scripts.typecheck="tsc --noEmit"
npm pkg set scripts.test="vitest run"
npm pkg set scripts.test:e2e="playwright test"

echo "Done. Next: copy design/tokens.css and design/motion.ts into src/, then start Week 0 issues."
