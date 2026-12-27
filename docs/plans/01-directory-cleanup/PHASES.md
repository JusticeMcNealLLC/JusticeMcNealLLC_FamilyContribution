# Phases

| Phase | Status | Depends | Parallel | Do | Exit | Do not |
|---|---|---|---|---|---|---|
| 1 | Done | — | solo | Correct the entry docs so agents see the real tree | README structure and docs index match disk | Move or delete files |
| 2 | Done | 1 | solo | Ignore scratch; classify every stray path | `.gitignore` covers scratch; candidate list written | Delete or untrack anything |
| 3 | Done | 2 | solo | Finish remaining doc mismatches; prepare the approval list | Justin has a named list of destructive actions | Delete, move, or archive without his go |
| 4 | Done locally | 3 | solo | After Justin's go, apply only the approved removals and verify | Approved items gone; unapproved and legal files still present; dirty test deletions untouched | Touch anything not on the approved list |

## Phase 1

### Goal

Give agents a correct map. Update the root README Project Structure and `docs/README.md` to the folders that exist. Do not reorganize source.

### Target files

- `README.md` (Project Structure section only)
- `docs/README.md`

### Do not

- Move, rename, or delete any file.
- Edit `.cursor/rules/` or the JMT root `AGENTS.md`.
- Rewrite legal or business docs.
- Change the existing dirty git state.

### Exit check

- Root README no longer lists `auth/` as a folder. It names `pages/login/`, `pages/reset-password/`, `pages/portal/`, and says `portal/` is redirect stubs to `pages/portal/`.
- Root README names `js/pages/` as page entries and `js/portal/` as legacy feature bundles, matching `.cursor/rules/js-file-structure.mdc`.
- Root README names `react/` as source and `js/react/` as the built output.
- `docs/README.md` lists `docs/plans/`, `docs/todo.md`, `docs/superpowers/`, and `docs/officialDocs/`, and still points legal writing at `docs/legal/official/`.
- `git status --porcelain` still shows the same pre-existing deletions.

## Phase 2

### Goal

Stop scratch from looking like project source, and write a keep / ignore / ask list. No removals.

### Target files

- `.gitignore`
- The candidate list at the bottom of this file.

### Do not

- Delete the root `-` file, `.tmp/`, `upgradeImports/`, `docs/todo.md`, or `docs/superpowers/`.
- Untrack `.tmp/` yet.
- Ignore `docs/legal/` or other docs.
- Add secret files beyond what `.gitignore` already ignores.

### Exit check

- `.gitignore` contains `.tmp/`.
- `git check-ignore -v .tmp/mobile.png` reports the new rule.
- The candidate list below is still accurate against disk, with any correction noted.

## Phase 3

### Goal

Finish any remaining non-destructive documentation, then stop and ask Justin which destructive items to approve.

### Target files

- `README.md`, `docs/README.md` only if Phase 1 left a mismatch.
- This plan's status lines.

### Do not

- Delete, move, rename, archive, or untrack anything.
- Commit or push.
- Restore deleted tests.

### Exit check

- Entry docs from Phase 1 still match a fresh top-level listing.
- Justin is given the approval list below, and nothing on it has been changed.

## Phase 4

### Goal

Apply only the removals Justin approved, then verify the tree is cleaner and nothing protected was lost.

### Target files

- Only paths Justin approved from the approval list.
- `.gitignore` if an approved untrack needs the ignore rule to stay.

### Do not

- Act on an item Justin did not approve.
- Delete legal docs, business docs, or unclear files.
- Commit or push unless Justin asks.
- Change `JusticeMcNealLegacyFoundation`.

### Exit check

- Each approved path is gone or untracked, shown by `git status --porcelain -- <path>` or a directory listing.
- Each unapproved candidate is still present.
- `docs/legal/official/` file count is unchanged from the Phase 1 baseline.
- Pre-existing `test/` deletions are still unstaged deletions unless Justin approved a decision about them.
- Root README and `docs/README.md` still match the resulting tree.

## Candidate list and approvals

Nothing below is deleted, moved, or untracked until Justin gives an explicit go for that item.

| Path | Finding | Default | Needs Justin's go to |
|---|---|---|---|
| root `-` | untracked, 0 bytes | leave | delete |
| `.tmp/*.png` | 4 tracked screenshots; script writes here | gitignore the folder | remove the PNGs from git |
| `upgradeImports/` | tracked `nav.js`, `nav.css`; no reference to the folder name | keep | delete or archive, only if he confirms unused |
| `docs/todo.md` | untracked notes, not the product backlog | keep | move under `docs/business/` |
| `docs/superpowers/plans/` | 2 older untracked plans | keep | move or rewrite |
| `portal/*.html` | 18 redirects to `pages/portal/`; `sw.js` precaches `/portal/settings.html` | keep | remove |
| `docs/officialDocs/index.html` | redirect to `docs/legal/official/` | keep | remove |
| deleted `test/` (165) and `colorado2028.md` | already deleted in the working tree; CI still runs `test/_smoke-*.js` | leave dirty state | restore, or commit the deletions |
| `scripts/unwrap-*.js`, `scripts/*colorado*` | one-off scripts | keep | archive |

## Implementation notes (2026-12-27)

- Phases 1-3 done. Phase 4 not started. Waiting on Justin's named approvals. Finishing the whole plan was not treated as a go for any deletion, move, archive, or untrack.
- Candidate list rechecked against disk. No path on it was removed.
- git check-ignore -v .tmp/mobile.png exits 1 because the PNG is still tracked. git check-ignore -v --no-index .tmp/mobile.png reports .gitignore:22:.tmp/.
- upgradeImports is named in the root README map only. No code file references the folder.
- .gitignore already ended with UTF-16 text for dump.sql and dump_invoices.sql. The .tmp/ rule was appended as ASCII. Those earlier bytes were left unchanged.
