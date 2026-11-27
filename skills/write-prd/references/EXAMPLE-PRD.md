# Example PRD

A finished Lite-mode PRD for a fictional brownfield app, showing the bar each section should meet. The product, numbers, and names are invented for illustration; in a real PRD each one comes from the user, the codebase, or a `TBD`. The user wrote in English, so the body is English.

---

# PRD: Self-Service Password Reset

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | Dina (Product) |
| Last updated | 2026-11-27 |
| Mode | Lite |
| Related | Support ticket export Q3; ADR-004 (email provider) |

## 1. Overview

**Problem:** Users of Tasklane who forget their password must email support, wait a median of 9 hours, and often abandon their workspace.

**Solution:** Add a "Forgot password?" flow that emails a one-time reset link and lets users set a new password themselves.

**Why now:** Password tickets are 38% of support volume and the support team shrinks from 4 to 3 people in January.

## 2. Problem & Context

- **Current state:** No reset flow exists. Support manually resets passwords from the admin panel after verifying identity by email.
- **Pain points:**
  - Users are locked out for hours.
  - Support spends about 25 hours per week on resets.
- **Evidence:** Q3 support export: 1,240 password tickets out of 3,260 total; median first response 9 h.

## 3. Goals & Success Metrics

| ID | Goal | Metric | Baseline | Target | Measured by | Timeframe |
|---|---|---|---|---|---|---|
| G-1 | Cut support load from resets | Password tickets per week (Primary) | 95 | ≤ 20 | Helpdesk tag `password` | 60 days after launch |
| G-2 | Users regain access quickly | Median time from request to successful login | 9 h | ≤ 10 min | `reset_requested` → `login_success` events | 30 days after launch |

**Guardrails:** Account-takeover reports stay at 0 per month; login error rate stays ≤ 1%.

## 4. Non-Goals & Boundaries

### 4.1 Non-Goals

- **NG-1:** SMS or authenticator-app reset (not planned).
- **NG-2:** Changing password from account settings while logged in (deferred to Phase 2).
- **NG-3:** Single sign-on or social login (not planned).
- **NG-4:** Admin-initiated bulk resets (not planned).

### 4.2 Agent Boundaries

- ✅ **Always:** Reuse the existing `Mailer` service and email layout; run `npm test` and `npm run lint` before marking a story done.
- ⚠️ **Ask first:** Adding a new npm dependency; changing the `users` table beyond the fields in 10.3.
- 🚫 **Never:** Log tokens or passwords; reveal whether an email address has an account.

## 5. Users & Personas

| Persona | Description | Primary need |
|---|---|---|
| Workspace member | Non-technical team member, mostly on desktop web | Get back in without contacting anyone |
| Support agent | Handles the helpdesk queue | Fewer manual resets |

**Roles & permissions:**

| Action | Anonymous visitor | Logged-in member |
|---|---|---|
| Request reset link | ✅ | ✅ |
| Set new password via link | ✅ (valid token) | ✅ (valid token) |

## 6. User Stories & Acceptance Criteria

### US-001: Request a reset link

- **Priority:** P0
- **Story:** As a workspace member, I want to request a reset link by email so that I can regain access without support.
- **Acceptance criteria:**
  - [ ] **Given** I am on the login page, **when** I click "Forgot password?" and submit a registered email, **then** I see "If an account exists, we sent a link" and an email arrives within 2 minutes.
  - [ ] **Given** I submit an unregistered email, **when** the form is sent, **then** I see the same message and no email is sent.
  - [ ] **Given** I have requested 5 links in the last 15 minutes, **when** I request again, **then** I see "Too many attempts, try again in 15 minutes".
- **Requirements:** FR-001, FR-002, FR-003

### US-002: Set a new password

- **Priority:** P0
- **Story:** As a workspace member, I want to set a new password from the email link so that I can log in again.
- **Acceptance criteria:**
  - [ ] **Given** a link younger than 30 minutes, **when** I open it and submit a valid new password twice, **then** I am logged in and redirected to my workspace.
  - [ ] **Given** a link that is expired or already used, **when** I open it, **then** I see "This link has expired" with a button to request a new one.
  - [ ] **Given** a new password shorter than 10 characters, **when** I submit, **then** I see the rule inline and the password is not changed.
- **Requirements:** FR-004, FR-005, FR-006

### US-003: Notify on password change

- **Priority:** P1
- **Story:** As a workspace member, I want an email when my password changes so that I notice if it was not me.
- **Acceptance criteria:**
  - [ ] **Given** my password was reset, **when** the change is saved, **then** I receive a "Your password was changed" email within 2 minutes.
- **Requirements:** FR-007

## 7. Functional Requirements

| ID | Requirement | Level | Story |
|---|---|---|---|
| FR-001 | The login page shows a "Forgot password?" link that opens the reset request form. | MUST | US-001 |
| FR-002 | Submitting the form returns the same response whether or not the email exists. | MUST | US-001 |
| FR-003 | The system limits reset requests to 5 per email and 20 per IP per 15 minutes. | MUST | US-001 |
| FR-004 | Reset tokens are single-use, random (≥ 128 bits), stored hashed, and expire 30 minutes after issue. | MUST | US-002 |
| FR-005 | A successful reset invalidates all other sessions of that user. | MUST | US-002 |
| FR-006 | New passwords must be at least 10 characters and must not match the previous password. | MUST | US-002 |
| FR-007 | The system emails the user after every successful password change. | SHOULD | US-003 |

## 8. Non-Functional Requirements

| ID | Category | Requirement |
|---|---|---|
| NFR-001 | Performance | Reset request endpoint p95 ≤ 400 ms excluding email delivery. |
| NFR-002 | Security | Tokens and passwords never appear in logs, URLs other than the reset link, or analytics. |
| NFR-003 | Accessibility | Both forms meet WCAG 2.2 AA and work by keyboard only. |
| NFR-004 | Observability | Emit `reset_requested`, `reset_completed`, `reset_rate_limited` events. |

Reliability: N/A: inherits the existing app SLA; no new service.

## 9. User Experience & Flows

### 9.1 Primary flow

1. User clicks "Forgot password?" on the login page.
2. User enters email and submits; sees the neutral confirmation message.
3. User opens the email and clicks the link.
4. User enters the new password twice and submits.
5. User is logged in and lands on their workspace.

### 9.2 States & edge cases

| Screen / endpoint | Loading | Empty | Error | Success |
|---|---|---|---|---|
| Request form | Button shows spinner, disabled | Submit disabled until email is valid | Rate-limit message | Neutral confirmation |
| New password form | Button spinner | Submit disabled until both fields match | Inline rule; expired-link page | Redirect to workspace |

**Edge cases:** Two links requested: only the newest works. Link opened on another device: works. User already logged in opens link: reset proceeds and other sessions end.

**Design references:** Reuse `AuthCard` and `TextField` components from the login page.

## 10. Technical Considerations

### 10.1 Tech stack

| Layer | Choice | Reason |
|---|---|---|
| Frontend | Next.js 15 (existing) | Existing app |
| Backend | Next.js route handlers (existing) | Existing pattern for auth endpoints |
| Database | PostgreSQL 16 via Prisma (existing) | Existing |
| Email | Existing `Mailer` service (Postmark) | ADR-004 |

### 10.2 Architecture overview

The request form calls a new reset-request endpoint, which creates a hashed token row and sends an email through `Mailer`. The link opens a reset page that calls a reset-confirm endpoint; it validates the token, updates the password hash, deletes the user's other sessions, and creates a new session.

### 10.3 Data model

| Entity | Key fields | Notes |
|---|---|---|
| PasswordResetToken (new) | id, userId, tokenHash, expiresAt, usedAt | Index on tokenHash; rows older than 7 days purged daily |

### 10.4 Interfaces & integrations

| Interface | Direction | Contract |
|---|---|---|
| Reset request endpoint | in | Input: email. Output: 202 always; 429 when rate limited. |
| Reset confirm endpoint | in | Input: token, newPassword. Output: 200 + session; 400 invalid password; 410 expired/used token. |
| Postmark via `Mailer` | out | Templates `password-reset`, `password-changed`. |

### 10.5 Constraints

- Existing bcrypt cost factor (12) is kept.

## 11. AI System Requirements

N/A: no AI component.

## 12. Testing & Verification

| Level | Covers | Notes |
|---|---|---|
| Unit | Token expiry and single use (FR-004), password rules (FR-006) | |
| Integration | Both endpoints incl. rate limit (FR-003) and session invalidation (FR-005) | Test DB |
| End-to-end | Primary flow 9.1 with a captured email | Playwright, existing setup |
| Manual / UAT | Email copy and layout in Gmail and Outlook | Support lead signs off |

**Definition of Done (every story):** acceptance criteria pass as automated tests where feasible; lint, type check, and test suite pass; no new errors in logs; docs updated where behaviour changed.

## 13. Assumptions & Dependencies

| ID | Type | Statement | If wrong |
|---|---|---|---|
| A-1 | Assumption | Users have access to the email on their account. | Ticket volume falls less than G-1 targets. |
| D-1 | Dependency | Postmark sending limits cover +3,000 emails per month. | Upgrade plan before launch. |

## 14. Risks & Mitigations

| ID | Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|---|
| R-1 | Reset emails land in spam | Med | High | Use the existing verified domain; test with seed inboxes before launch | Dina |
| R-2 | Abuse to spam victims with reset emails | Low | Med | Rate limits in FR-003 | Eng lead |

## 15. Implementation Plan

### Phase 1: Reset MVP

- **Goal:** Any member can reset a forgotten password without support.
- **Stories:** US-001, US-002
- **Steps:**
  1. Token model, request endpoint, and reset email, end to end with an integration test. (US-001)
  2. Request form on the login page with neutral confirmation and rate limiting. (US-001)
  3. Confirm endpoint with token validation, password rules, and session invalidation. (US-002)
  4. New password page with expired-link state, plus the end-to-end test of the full flow. (US-002)
- **Exit criteria:** All US-001 and US-002 criteria pass in staging; `reset_requested` and `reset_completed` events visible in analytics.

### Phase 2: Hardening

- **Goal:** Users are alerted to unexpected password changes.
- **Stories:** US-003
- **Steps:**
  1. Password-changed email sent after a successful reset. (US-003)
- **Exit criteria:** US-003 criterion passes in staging.

## 16. Release & Rollout

- **Rollout:** Feature flag `password_reset`; 10% of users for 3 days, then 100%.
- **Migration:** New table only; no backfill.
- **Rollback:** Turn the flag off; the table can stay.
- **Communication:** Help-center article; support briefed one day before 100%.

## 17. Open Questions

| ID | Question | Owner | Blocking? | Due |
|---|---|---|---|---|
| Q-1 | Should the reset also verify an unverified email address? | Dina | No | 2026-12-04 |

## 18. Glossary

| Term | Definition |
|---|---|
| Workspace | A team's shared space in Tasklane. |
| Reset token | The one-time secret embedded in the reset link. |

## 19. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | 2026-11-27 | Initial draft |
