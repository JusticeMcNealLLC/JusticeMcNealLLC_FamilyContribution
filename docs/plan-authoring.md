# Plan authoring bar

New plans use the lean 2-file format.

## Files

`docs/plans/<NN-kebab>/README.md` and `PHASES.md`. No `PROMPTS.md`.

## README.md (≤ ~5 KB)

- Goal
- Done when
- Status
- Locked decisions
- Out of scope

Do not repeat phase specs.

## PHASES.md

Phase table columns: Status, Depends, Parallel, Do, Exit, Do not.

Then one `## Phase N` section per phase:

- Goal
- Target files
- Do not
- Exit check

## Size

Aim for 3–5 chunky phases. Do not drop tests, migrations, safety checks, or Exit evidence to get there.

Skip a plan folder for a small 1–2 file fix.