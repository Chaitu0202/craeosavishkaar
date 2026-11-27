#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
echo "[1/4] TypeScript typecheck"
npm run lint
echo "[2/4] Vite production build"
npm run build
echo "[3/4] Database contract validation"
npm run db:validate
echo "[4/4] Analytics checks + Python tests"
npm run analytics:check
npm run analytics:test
echo "CareOS verification complete."
