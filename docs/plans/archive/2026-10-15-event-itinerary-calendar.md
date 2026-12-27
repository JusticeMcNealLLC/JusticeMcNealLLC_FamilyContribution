# Event Itinerary Calendar Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Let event creators configure a date-by-date itinerary and show it as a visual calendar inside the event's Itinerary tab.

**Architecture:** Store structured itinerary data in a dedicated `events.itinerary` JSONB column. A shared browser helper normalizes the data and renders the calendar; the portal creator sheet edits the same structure, while both portal and public detail views pass it into the existing About-tab renderer.

**Tech Stack:** Vanilla JavaScript, HTML template strings, CSS, Supabase/Postgres JSONB, Node smoke tests, esbuild portal bundle.

**Spec:** User request in chat: visual calendar for chosen event dates, daily activities, creator configuration, and Colorado Snowboarding Trip 2027 schedule.

## Global Constraints

- Preserve existing free-form About tabs and current event content.
- Support multiple activities on one date.
- Use the event's start/end dates to generate the calendar days.
- Keep the Colorado trip at December 14–18, 2027 (5 days / 4 nights), with arrival and departure as rest days.

## Review Focus

- Events crossing a month boundary still render every event date in the correct month.
- Existing events without itinerary data do not gain an empty calendar.
- Multiple same-day activities remain visible and editable.
- Date edits in the creator flow resync day rows without discarding matching-date activities.
- Unsafe user-entered titles/details are escaped before calendar HTML is inserted.

---

### Task 1: Shared itinerary model and detail calendar

**Files:**
- Create: `js/components/events/itinerary.js`
- Modify: `js/components/events/about-tabs.js`
- Modify: `js/portal/events/main.js`
- Modify: `js/portal/events/detail.js`
- Modify: `js/events/index.js`
- Modify: `events/index.html`
- Modify: `css/pages/portal/events/detail.css`
- Test: `test/_smoke-event-itinerary-calendar.js`

**Interfaces:**
- Produces `window.EventsItinerary.normalizeConfig(raw)`, `syncDaysToRange(config, start, end, timezone)`, and `calendarHtml(config, event)`.
- `EventsAboutTabs.aboutTabsHtml(tabs, { overview, itinerary, event })` renders the structured calendar for an Itinerary tab and adds a virtual Itinerary tab when enabled.

- [ ] Write and run the failing smoke test for the shared contract, tab integration, date range, same-day activities, and HTML escaping.
- [ ] Implement the shared normalizer/calendar and wire it into portal/public About-tab rendering.
- [ ] Add responsive calendar styles and run the smoke test plus syntax checks.

### Task 2: Creator itinerary configuration and persistence

**Files:**
- Create: `js/portal/events/create/step-itinerary.js`
- Modify: `js/portal/events/main.js`
- Modify: `js/portal/events/create/sheet.js`
- Modify: `js/portal/events/create/submit.js`
- Modify: `js/portal/events/create/step-review.js`
- Create: `supabase/migrations/20261015010000_event_itinerary.sql`
- Test: extend `test/_smoke-event-itinerary-calendar.js`

**Interfaces:**
- `STATE.form.itinerary` is `{ enabled: boolean, days: [{ date, title, activities: [{ id, title, details }] }] }`.
- The new creator step appears after When & Where, uses the selected date range, supports add/remove activities per date, and submit persists normalized `itinerary`.

- [ ] Add failing assertions for creator step registration, editor fields, hydration, submit persistence, and migration.
- [ ] Implement the editor, state defaults/hydration, submit record, and review summary.
- [ ] Run creator smoke coverage and rebuild/verify the portal bundle.

### Task 3: Colorado itinerary and amenity seed data

**Files:**
- Modify: `scripts/fill-colorado-event-content-2028.sql`
- Modify: `scripts/create-colorado-event-2028.sql`
- Modify: `scripts/prep-colorado-dry-run-2028.sql`
- Modify: `test/_smoke-event-colorado-content.js`
- Modify: `test/_smoke-event-colorado-create.js`

**Interfaces:**
- Colorado itinerary is enabled for December 14–18, 2027 with arrival/rest on Dec 14, snowboarding on Dec 15, snowboarding + ice skating on Dec 16, snow tubing on Dec 17, and departure/rest on Dec 18.
- Colorado amenity voting remains multiple-choice with four options: snowboarding, snow tubing, ice skating, and group dinner.

- [ ] Add failing assertions for the five-day itinerary, two rest days, same-day combination, and four options.
- [ ] Update the idempotent seed/create SQL and run the smoke tests.
- [ ] Apply the event content update to the existing Colorado event only if the configured database is available, then verify the row.

