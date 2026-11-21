# skillrouter — Agent Instructions

## Commands
- Install (frozen dev): `pnpm install` (or `npm ci --omit=dev --omit=optional --ignore-scripts` for release install)
- Build / Typecheck: `npm run build` (`tsc -p tsconfig.json`)
- Unit tests: `npm test` (`tsc -p tsconfig.json && node scripts/test.mjs`)
- Release check: `npm run check:release`
- Full verify gate: `bash scripts/verify.sh`
- Smoke suites: `npm run smoke:release` | `npm run smoke:reliability`
- File-scoped test: `npm run build && node --test dist/test/<name>.test.js`

## Layout
- `src/` — TypeScript source (`cli.ts`, `mcp.ts`, `service.ts`, `service-client.ts`, `hint.ts`, `install.ts`, `search.ts`, `bm25.ts`, `embed.ts`, `gate.ts`)
- `test/` — Node test suite executed via `scripts/test.mjs`
- `scripts/` — build, test, release, reliability, and `verify.sh` scripts
- `skills/` & `hooks/` — bundled routing skill and host hook templates
- `eval/` — synthetic routing fixture and eval suite

## Hard Rules
- Keep package unpublished on npm until release reliability gates pass (`npm run check:release`, `npm run smoke:reliability`, and user confirmation).
- Preserve existing host configs and write timestamped backups before modifying host files in `install.ts` or `trim.ts`.
- Never log, commit, or print user credentials or private host config values.
- Use Node 20+ ESM (`"type": "module"`). Keep `dist/` in sync with `src/` when running release checks.

## Done Means
- `bash scripts/verify.sh` exits `0` (`npm run build`, `node scripts/test.mjs`, and `npm run check:release`).
- After 3 failed rounds on the same check, stop and ask instead of looping.
- Update `PROJECT_SUMMARY.md` after meaningful behavioral or architectural changes.

## Read When Relevant
- Architecture & current state: `PROJECT_SUMMARY.md`
- Install / support matrix: `docs/INSTALL.md`, `docs/SUPPORT.md`
- Library management & recovery: `docs/REFERENCE.md`, `docs/TROUBLESHOOTING.md`
- Contribution & release conventions: `CONTRIBUTING.md`, `.agents/rules/testing-and-release.md`
