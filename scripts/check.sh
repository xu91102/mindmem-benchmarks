#!/usr/bin/env bash
set -euo pipefail

npm run typecheck -- --project tsconfig.bench.json
npm test -- --maxWorkers=2 --reporter=default --reporter=json --outputFile.json=vitest.json
if [[ $(uname -s) == Darwin ]]; then
  node -e 'const report = require("./vitest.json")
    if (report.numPassedTests !== report.numTotalTests || !report.numPassedTests) process.exit(1)'
  python=${MINDMEM_TEST_PYTHON:-python3.12}
  "$python" -c 'import sys; assert sys.version_info[:2] == (3, 12)'
  for suite in context path reconsider recovery; do
    "$python" -B -m unittest discover -s "research/fidelity/repair/$suite" -p 'test_*.py'
  done
fi
