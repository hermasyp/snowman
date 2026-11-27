# Example PRDs

Two finished PRDs for a fictional note-taking app, Orbit Notes, showing the bar each mode should meet. Everything about Orbit Notes is invented, including its stack, numbers, and infrastructure. Copy the structure, the source tags, and the level of precision; take every value from your own project.

- Example 1 is **Lite** (a new capability with a new endpoint and table).
- Example 2 is **Micro** (one change to existing behaviour).

---

# PRD: Self-Service Password Reset

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | Rani (Product) |
| Last updated | 2026-11-27 |
| Mode | Lite |
| Related | ADR-007 (email provider) |

## 1. Overview

**Problem:** Orbit Notes users who forget their password must email support and wait a median of 9 h [user] before they can log in again.

**Solution:** A "Forgot password?" flow that emails a one-time link and lets users set a new password themselves.

**Why now:** Password tickets are 38% of support volume [user], and the support team shrinks in January [user].

## 2. Problem & Context

- **Current state:** No reset flow exists [code]. Support resets passwords by hand from the admin console [user].
- **Pain points:**
  - Users are locked out for hours.
  - Support spends about 25 h per week on resets [user].
- **Evidence:** Q3 helpdesk export: 1,240 of 3,260 tickets tagged `password` [user].

## 3. Goals & Success Metrics

| ID | Goal | Metric | Baseline | Target | Measured by | Timeframe |
|---|---|---|---|---|---|---|
| G-1 | Support stops handling resets | Tickets tagged `password` per week (Primary) | 95 [user] | ≤ 20 [user] | Helpdesk tag report [user] | 60 days after launch |
| G-2 | Locked-out users get back in quickly | Median time from reset request to login | 9 h [user] | ≤ 10 min (A-1) | `reset_requested` → `login_success` in the existing event log [code] | 30 days after launch |

**Guardrails:** Account-takeover reports stay at 0 per month [user], counted in the existing security incident log [user].

## 4. Non-Goals & Boundaries

### 4.1 Non-Goals

- **NG-1:** SMS or authenticator-app reset (not planned).
- **NG-2:** Changing the password from settings while logged in (deferred to Phase 2).
- **NG-3:** Single sign-on (not planned).

### 4.2 Agent Boundaries

- ✅ **Always:** Send email through the existing `Notifier` module [code]; return errors in the existing JSON error shape [code].
- ⚠️ **Ask first:** Adding a gem; changing the `users` table beyond section 10.3.
- 🚫 **Never:** Log tokens or passwords; reveal whether an email address has an account.

## 5. Users & Personas

| Persona | Description | Primary need |
|---|---|---|
| Note taker | Signed-up user, desktop and mobile web [code] | Regain access without contacting anyone |

**Roles & permissions:**

| Action | Anonymous visitor | Signed-in user |
|---|---|---|
| Request reset link | ✅ | ✅ |
| Set new password with a valid token | ✅ | ✅ |

## 6. User Stories & Acceptance Criteria

### US-001: Request a reset link

- **Priority:** P0
- **Story:** As a note taker, I want to request a reset link by email so that I can regain access without support.
- **Acceptance criteria:**
  - [ ] **Given** a registered email, **when** I submit the reset form, **then** I see "If an account exists, we sent a link".
  - [ ] **Given** an unregistered email, **when** I submit the form, **then** I see the same message and no email is queued.
  - [ ] **Given** 5 requests for one email in the last 15 minutes (A-2), **when** I submit again, **then** the response is 429.
- **Requirements:** FR-001, FR-002, FR-003

### US-002: Set a new password

- **Priority:** P0
- **Story:** As a note taker, I want to set a new password from the email link so that I can log in again.
- **Acceptance criteria:**
  - [ ] **Given** an unused token issued less than 30 minutes ago (A-2), **when** I submit a valid new password, **then** I am signed in and land on my notes.
  - [ ] **Given** an expired or used token, **when** I open the link, **then** I see "This link has expired" and a button to request a new one.
  - [ ] **Given** a password shorter than 10 characters [code], **when** I submit, **then** the response is 422 and the password is unchanged.
- **Requirements:** FR-004, FR-005

## 7. Functional Requirements

| ID | Requirement | Level | Story |
|---|---|---|---|
| FR-001 | The reset request responds identically whether or not the email exists, including response time within ±50 ms (A-2). | MUST | US-001 |
| FR-002 | Requests are limited per email and per IP; limits in A-2. | MUST | US-001 |
| FR-003 | The reset email contains a single link and no account details. | MUST | US-001 |
| FR-004 | Tokens are random (≥ 128 bits), stored hashed, single-use, and the newest token invalidates older ones. | MUST | US-002 |
| FR-005 | A successful reset ends all other sessions of that user. | MUST | US-002 |

## 8. Non-Functional Requirements

| ID | Category | Requirement |
|---|---|---|
| NFR-001 | Security | Tokens and passwords never appear in logs or analytics events [code: log filter list]. |
| NFR-002 | Observability | Emit `reset_requested` and `reset_completed` to the existing event log [code]. |

Performance, accessibility, reliability: N/A: two small forms on existing pages; no new service.

## 9. User Experience & Flows

### 9.1 Primary flow

1. User clicks "Forgot password?" on the sign-in page.
2. User submits their email and sees the neutral confirmation.
3. User opens the email link and submits a new password.
4. User is signed in and lands on their notes.

### 9.2 States & edge cases

| Screen / endpoint | Loading | Empty | Error | Success |
|---|---|---|---|---|
| Request form | Button disabled with spinner | Submit disabled until email is valid | 429 message | Neutral confirmation |
| New password form | Button disabled with spinner | Submit disabled until both fields match | 422 inline rule; expired-link page | Redirect to notes |

**Edge cases:** Two links requested: only the newest works (FR-004). Link opened on another device: works.

**Design references:** Reuse the sign-in page's form components [code].

## 10. Technical Considerations

### 10.1 Tech stack

| Layer | Choice | Reason |
|---|---|---|
| Web app | Rails 7.2 [code] | Existing |
| Database | PostgreSQL 16 [code] | Existing |
| Email | `Notifier` module over the existing provider [code] | ADR-007 |

### 10.2 Architecture overview

The request endpoint creates a hashed token row and queues an email through `Notifier` [code]. The confirm endpoint validates the token, updates the password hash, deletes the user's other sessions, and starts a new session.

### 10.3 Data model

| Entity | Key fields | Notes |
|---|---|---|
| PasswordResetToken (new) | user_id, token_hash, expires_at, used_at | Unique index on token_hash |

### 10.4 Interfaces & integrations

| Interface | Direction | Contract |
|---|---|---|
| `POST /password_resets` | in | Input: email. 202 always; 429 when rate limited. Public. |
| `PUT /password_resets/:token` | in | Input: password. 200 + session; 422 invalid password; 410 expired or used token. Public, token-authorized. |

### 10.5 Constraints

- Existing bcrypt cost is kept [code].

## 12. Testing & Verification

| Level | Covers | Notes |
|---|---|---|
| Unit | FR-004 token rules | |
| Integration | Both endpoints, FR-001–FR-005 | Existing request specs [code] |
| End-to-end | Flow 9.1 with a captured email | Existing system tests [code] |

**Definition of Done (every story):** acceptance criteria pass as automated tests where feasible; the project's existing lint, type check, and test commands pass; docs updated where behaviour changed.

## 13. Decisions, Assumptions & Dependencies

| ID | Type | Statement | Source | If wrong |
|---|---|---|---|---|
| DEC-1 | Decision | Email is the only reset channel. | user, round 1 | |
| A-1 | Assumption | Target of ≤ 10 min median time to regain access. | agent | Adjust G-2 after one month of data. |
| A-2 | Assumption | Engineering defaults: token lifetime 30 min; 5 requests per email and 20 per IP per 15 min; ±50 ms response-time parity. | agent | Tune in Phase 2. |
| D-1 | Dependency | Email provider quota covers about 3,000 extra emails per month. | user | Upgrade plan before launch. |

## 14. Risks & Mitigations

| ID | Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|---|
| R-1 | Reset emails land in spam | Med | High | Send from the existing verified domain [code]; check with seed inboxes before launch | Rani |
| R-2 | Abuse to flood someone's inbox | Low | Med | Rate limits in FR-002 | TBD |

**Failure states:** N/A: no money moves and no bulk output.

## 15. Implementation Plan

### Phase 1: Reset MVP

- **Goal:** Any user can reset a forgotten password without support.
- **Stories:** US-001, US-002
- **Steps:**
  1. Request flow end to end: token table, request endpoint with rate limits, email, form, and tests. (US-001)
  2. Confirm flow end to end: confirm endpoint, session reset, new-password page with expired state, and the end-to-end test of flow 9.1. (US-002)
- **Exit criteria:** All US-001 and US-002 criteria pass in CI [code]; both events appear in the event log on the existing preview environment [code].

## 16. Release & Rollout

- **Rollout:** Existing `Flipper` flag `password_reset` [code], on for staff first, then everyone.
- **Migration:** New table only.
- **Rollback:** Turn the flag off; the table can stay.
- **Communication:** Help-center article; support briefed before launch.

## 17. Open Questions

| ID | Question | Owner | Blocking? | Due |
|---|---|---|---|---|
| Q-1 | Should a reset also confirm an unconfirmed email address? | Rani | No | TBD |

## 18. Glossary

| Term | Definition |
|---|---|
| Reset token | The one-time secret inside the reset link. |

## 19. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | 2026-11-27 | Initial draft. Audits: 31 tags, 9 inputs, 9 order lines checked; 0 open. |

---

# PRD: Oldest-First Sort for the Notes List

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | TBD |
| Last updated | 2026-11-27 |
| Mode | Micro |
| Related | none |

## 1. Overview

**Problem:** The notes list only sorts newest first [code], so users reviewing a project from the start scroll to the end.

**Solution:** Accept `sort=oldest` on the notes list endpoint.

**Why now:** TBD (Q-1).

## 4. Non-Goals & Boundaries

### 4.1 Non-Goals

- **NG-1:** Sort controls in the mobile app (not planned).

### 4.2 Agent Boundaries

- ✅ **Always:** Validate `sort` with the existing params schema [code].
- ⚠️ **Ask first:** Adding a database index.
- 🚫 **Never:** Change the default order.

## 6. User Stories & Acceptance Criteria

### US-001: Sort notes oldest first

- **Priority:** P0
- **Story:** As a note taker, I want to list notes oldest first so that I can read a project in the order it was written.
- **Acceptance criteria:**
  - [ ] **Given** notes created on day 1, 2, and 3, **when** I request `sort=oldest`, **then** they return in order 1, 2, 3.
  - [ ] **Given** two notes with the same creation time, **when** I request `sort=oldest`, **then** they are ordered by id ascending, identically on every page.
  - [ ] **Given** `sort=unknown`, **when** I request the list, **then** the response is 422.
  - [ ] **Given** no `sort` parameter, **when** I request the list, **then** the order is unchanged (newest first).
  - [ ] **Given** another user's session, **when** it requests `sort=oldest`, **then** the response equals the one characterization test CT-1 records for today's list endpoint, which contains none of my notes.
- **Requirements:** none (Micro)

## 10. Technical Considerations

### 10.4 Interfaces & integrations

| Interface | Direction | Contract |
|---|---|---|
| `GET /notes` | in | New allowed value `sort=oldest` (created_at asc, id asc). Other values and pagination unchanged [code]. |

## 12. Testing & Verification

| Level | Covers | Notes |
|---|---|---|
| Integration | All US-001 criteria | Existing request specs [code] |

## 13. Decisions, Assumptions & Dependencies

| ID | Type | Statement | Source | If wrong |
|---|---|---|---|---|
| A-1 | Assumption | Tie-break by id keeps pages stable. | agent | Pick another unique column. |

## 15. Implementation Plan

### Phase 1: Oldest-first sort

- **Stories:** US-001
- **Steps:**
  1. Record CT-1 (another user's list response today), then add the sort value, ordering, and request specs. (US-001)
- **Exit criteria:** All US-001 criteria pass in CI [code].

## 17. Open Questions

| ID | Question | Owner | Blocking? | Due |
|---|---|---|---|---|
| Q-1 | What triggered this request? | TBD | No | TBD |

## 19. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | 2026-11-27 | Initial draft. Audits: 9 tags, 2 inputs, 6 order lines checked; 0 open. |
