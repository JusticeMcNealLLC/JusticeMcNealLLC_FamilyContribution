# RSVP Custom Questions Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Let event creators configure multiple RSVP questions with a type and required/optional setting, then collect and store answers for members and guests, including the Colorado snowboarding pass question.

**Architecture:** Store the creator-defined question catalog on `events.rsvp_questions` and normalized answers in the manager-scoped `event_rsvp_answers` table keyed to each member or guest RSVP. A shared browser helper renders/reads/validates the RSVP form, while a small server-side helper validates and saves payloads in the RSVP and payment edge functions. The existing stepped RSVP wizard gets a Questions step whenever an event has questions; inline/portal paths also pass answers for compatibility.

**Tech Stack:** Vanilla JavaScript, ESM/esbuild portal bundle, Supabase/Postgres JSONB, Supabase Edge Functions in TypeScript, repository smoke tests.

**Spec:** User request in conversation: add a required yes/no question asking whether the attendee plans to snowboard on the big mountain, and make multiple configurable RSVP questions available in the event creation portal with question type and required/optional controls.

## Global Constraints

- Preserve existing RSVP flows for events with no custom questions.
- Support question types: yes/no, single choice, multiple choice, short text, and long text.
- Store answers keyed by stable question id; do not trust unknown question ids from clients.
- Required questions must block submission until answered; optional questions may remain blank.
- Paid checkout must save answers during checkout preparation without putting free-text answers in Stripe metadata.
- Do not expose RSVP answers publicly; keep them in the manager-scoped answer table.

## Review Focus

- A free event with only custom questions must open the RSVP prep flow and validate answers.
- A paid member/guest checkout must persist answers before Stripe webhook completion and leave the paid RSVP intact after the webhook.
- Yes/no and multiple-choice values must be normalized to the configured question type.
- Removing or changing question definitions while RSVPs exist must not silently erase stored answers; lock the creator step after the first RSVP, matching disclaimers/voting behavior.
- Existing events with an empty/missing question catalog must behave exactly as before.

### Task 1: Define the question contract and failing smoke coverage

**Files:**
- Create: `js/components/events/rsvp-questions.js`
- Create: `supabase/functions/_shared/rsvp-questions.ts`
- Create: `supabase/migrations/20261015020000_event_rsvp_questions.sql`
- Create: `test/_smoke-event-rsvp-questions.js`

**Interfaces:**
- Browser: `window.EventsRsvpQuestions.normalizeQuestions`, `hasQuestions`, `formFieldsHtml`, `readAnswersFromRoot`, `validateAnswers`, `summaryHtml`.
- Server: `normalizeQuestions(input)`, `validateAnswers(questions, answers)` returning a normalized answer map or a human-readable validation error.
- Database: `events.rsvp_questions JSONB`; private manager-scoped `event_rsvp_answers` rows keyed to member or guest RSVP.

- [x] Write smoke assertions for the exact question schema, helper APIs, migration columns, and Colorado question seed.
- [x] Run `node test/_smoke-event-rsvp-questions.js` and confirm it fails because the new helper/migration/seed do not exist.
- [x] Implement the browser/server contracts and idempotent migration with JSONB defaults.
- [x] Run the smoke test and confirm the contract checks pass.

### Task 2: Add creator configuration UI and persistence

**Files:**
- Create: `js/portal/events/create/step-questions.js`
- Modify: `js/portal/events/main.js`
- Modify: `js/portal/events/create/sheet.js`
- Modify: `js/portal/events/create/submit.js`
- Modify: `js/portal/events/create/step-review.js`
- Modify: `test/_smoke-event-rsvp-questions.js`

**Interfaces:**
- Creator state field: `STATE.form.rsvp_questions`.
- Creator step API: `window.EventsCreateSteps.questions = { html, wire, validate }`.
- Submitted event field: normalized `rsvp_questions`.

- [x] Add failing smoke assertions for the Questions step, type selector, required toggle, choice editor, edit hydration, submit persistence, and review summary.
- [x] Run the focused smoke test and confirm those assertions fail.
- [x] Implement add/remove question rows with types yes/no, single choice, multiple choice, short text, and long text; choice types accept one option per line.
- [x] Add lock behavior after existing RSVPs, hydrate existing events, validate the catalog, and persist it on create/edit.
- [x] Run the focused smoke test and confirm creator checks pass.

### Task 3: Collect answers in the RSVP surfaces

**Files:**
- Modify: `js/components/events/rsvp-wizard.js`
- Modify: `js/events/rsvp.js`
- Modify: `js/portal/events/engagement/rsvp.js`
- Modify: `js/portal/events/main.js`
- Modify: `events/index.html`
- Modify: `css/pages/portal/events/detail.css`
- Modify: `test/_smoke-event-rsvp-questions.js`

**Interfaces:**
- Wizard form field: `STATE.form.rsvp_answers`.
- RSVP payload field: `rsvp_answers` sent to `rsvp-member-party`, `rsvp-guest-free`, and `create-event-checkout`.

- [x] Add failing assertions for wizard `needsPrep`, Questions step rendering/validation, member/guest payload forwarding, and public/portal script wiring.
- [x] Run the focused smoke test and confirm RSVP checks fail.
- [x] Add a Questions step before legal/payment, preserve draft answers, validate before submit, and include answers in review output.
- [x] Add compatibility reads/validation/payload forwarding to inline public and portal RSVP handlers; add the shared browser script to the public page and bundle imports.
- [x] Add compact responsive question styling and run the focused smoke test.

### Task 4: Validate and persist answers server-side

**Files:**
- Modify: `supabase/functions/rsvp-member-party/index.ts`
- Modify: `supabase/functions/rsvp-guest-free/index.ts`
- Modify: `supabase/functions/create-event-checkout/index.ts`
- Modify: `supabase/functions/stripe-webhook/index.ts`
- Modify: `supabase/functions/_shared/paid-rsvp-prep.ts`
- Create: `supabase/migrations/20261015030000_event_rsvp_answers_private.sql`
- Create: `supabase/migrations/20261015040000_lock_event_rsvp_questions.sql`
- Modify: `test/_smoke-event-rsvp-questions.js`

**Interfaces:**
- All RSVP write paths consume `rsvp_answers` and validate it against `event.rsvp_questions`.
- Private answer storage: `event_rsvp_answers`; Stripe metadata does not carry free-text answers.

- [x] Add failing assertions for server payload destructuring, validation, private answer persistence, and paid checkout handling.
- [x] Run the focused smoke test and confirm edge-function checks fail.
- [x] Implement shared server validation, write answers to the private answer table for free/paid prep, and keep Stripe metadata free of answer content.
- [x] Run the focused smoke test and TypeScript syntax/build checks available in the repository.

### Task 5: Seed Colorado and ship the portal bundle

**Files:**
- Modify: `scripts/fill-colorado-event-content-2028.sql`
- Modify: `test/_smoke-event-colorado-content.js`
- Modify: `pages/portal/events.html`
- Modify: `sw.js`
- Modify: `js/sw-register.js`
- Generated: `js/portal/events/events.bundle.js`, `js/portal/events/events.bundle.js.map`

- [ ] Add the required Colorado question: “Do you plan on snowboarding on the big mountain?” with type `yes_no` and `required: true`.
- [x] Run the Colorado smoke test and confirm the seed contains the question.
- [x] Apply the migrations, update the live Colorado event using the existing fill script, and read back the question catalog.
- [x] Build and verify the portal bundle, bump cache/query versions, and run the focused RSVP/question tests plus `git diff --check`.
