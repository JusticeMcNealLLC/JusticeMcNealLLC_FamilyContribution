# Directory cleanup for AI development

## Goal

Make `JusticeMcNealLLC` easier for AI agents to navigate: accurate entry docs, less stray junk, predictable folders, and gitignore rules for scratch. Do not delete legal docs or anything whose purpose is unclear.

## Done when

- Root `README.md` project structure matches the folders that exist.
- `docs/README.md` lists the docs folders that exist, including `docs/plans/`.
- Scratch output is gitignored, and tracked scratch is removed from git only after Justin approves.
- Every delete, move, or archive candidate is listed with a reason, and none is applied without Justin's go.
- The pre-existing dirty tree (deleted `test/` files, deleted `colorado2028.md`) is unchanged unless Justin decides otherwise.
- `JusticeMcNealLegacyFoundation` is untouched.

## Status

Active - phases 1-3 done; phase 4 waiting on Justin named approvals

## Locked decisions

- Planning only until an implementation chat is asked to start a phase.
- Do not delete `docs/legal/`, `docs/business/`, or any file whose purpose is unclear.
- `docs/superpowers/plans/` stays unless Justin asks to rewrite or move it (`.cursor/rules/plans.mdc`).
- `portal/*.html` are redirect stubs to `pages/portal/`. Keep them unless Justin approves removal. `sw.js` still precaches `/portal/settings.html`.
- `docs/officialDocs/index.html` redirects to `docs/legal/official/index.html`. Keep it unless Justin approves removal.
- Do not move live source between `admin/`, `pages/`, `portal/`, `react/`, and `js/` in this plan. Document the split instead.
- Do not commit, push, or restore the existing working-tree deletions as part of cleanup.
- Never print `.env` or `.env.local`.
- Destructive steps need Justin's explicit go, named in Phase 3 and Phase 4.

## Checked layout (2026-12-27)

- Root stray: untracked 0-byte file named `-`.
- `.tmp/`: 4 tracked PNGs (~4.3 MB). `scripts/mobile-screenshot.mjs` writes `.tmp/mobile.png`. `.tmp/` is not in `.gitignore`.
- `upgradeImports/`: tracked `nav.js` and `nav.css`. No tracked file references the folder name `upgradeImports`. Purpose is unclear; do not delete without a go.
- `scripts/node_modules/`: present, already ignored by `node_modules/`.
- `docs/todo.md`: untracked notes (email-style), separate from `docs/product/todo.md`.
- `docs/superpowers/plans/`: 2 untracked older plans.
- `docs/README.md` describes `docs/product` and `docs/legal` but not `docs/plans/`, `docs/todo.md`, `docs/superpowers/`, or `docs/officialDocs/`.
- Root `README.md` is 14,148 bytes. Its Project Structure still shows `auth/` (folder does not exist) and describes `portal/` as the member pages. Real member/login pages are under `pages/`. `portal/` holds 18 small redirect stubs.
- JS is split on purpose in `.cursor/rules/js-file-structure.mdc`: `js/pages/{page}/` is the page-entry layout; `js/portal/` is legacy feature code. `react/` is TypeScript source; `js/react/` holds the built `settings.js` and source map.
- Git status before this plan: 173 lines, 166 unstaged deletions (165 under `test/`, plus `colorado2028.md`), 7 untracked paths. `test/` is absent on disk. `.github/workflows/events-bundle.yml` still runs several `test/_smoke-*.js` files.
- `.gitignore` covers `.env`, `.env.local`, OS/editor files, `supabase/.temp/`, `node_modules/`, and two dump SQL names. It does not cover `.tmp/`.

## Out of scope

- Executing cleanup in the planning chat.
- Rewriting product code, splitting large JS files, or migrating `js/portal/`.
- Restoring or committing deleted tests.
- Foundation repo changes.
- Live site, payment, or member-data changes.
