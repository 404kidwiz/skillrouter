---
trigger: model_decision
description: "Testing, hook reliability, and release verification rules for skillrouter. Read before modifying src/install.ts, src/service.ts, src/hint.ts, scripts/, or package.json."
---

# Testing & Release Rules

- Run `bash scripts/verify.sh` (`npm run build && node scripts/test.mjs && npm run check:release`) before declaring code changes complete.
- For changes touching `src/service.ts`, `src/service-client.ts`, `src/hint.ts`, or `src/install.ts`, also run `npm run smoke:reliability` and verify latency/timeout behavior.
- Never publish to npm or mutate live user host configs during tests; use isolated temp directories for install/trim/restore tests.
- Keep `npm-shrinkwrap.json` and `package.json` `files` consistent whenever adding packaged assets.
