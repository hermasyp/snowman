# Interview Guide

How to run step 2 of `write-prd`. The goal is the fewest questions that pass the readiness gate.

## Facts vs decisions

- A **fact** is discoverable: the current stack, existing auth, how a similar feature is built, which database is in use. Look it up in the codebase or docs. Ask only if it is genuinely not findable, and say where you looked.
- A **decision** belongs to the user: what to build, for whom, how success is measured, what is out of scope, which trade-off to take. Ask it, with a recommendation.

## Question format

Ask in **rounds**. One round is at most 5 numbered questions, all of them answerable now.

```
Round 1: a few questions before I draft the PRD. Answer like "1A 2C 3B", or in your own words.

1. What is the primary goal of this feature?
   A. Reduce support tickets about password resets (Recommended: matches the pain you described)
   B. Increase sign-up conversion
   C. Meet a compliance requirement
   D. Other: please describe

2. Who is the primary user?
   A. ...
```

Rules:

- Every question has 2–4 concrete options, then one last lettered "Other" option for free text (not counted in the 2–4).
- Exactly one option is marked **(Recommended)** with a reason of a few words, drawn from what you know so far.
- Options are mutually exclusive unless the question says "pick any".
- If the harness has a structured question tool (multiple-choice UI), use it with the same content.
- Write questions and options in the user's language.
- Order questions so the most scope-shaping ones come first.
- A question whose answer depends on another open question waits for the next round. Each round, re-check what is now answerable.
- After each round, restate in one line what you now know, then ask the next round or proceed to the brief.

Stop asking when the readiness gate in `SKILL.md` passes. Typical runs take 1–3 rounds. A detailed prompt may need zero rounds: go straight to the brief.

## Question bank

Pick only what the prompt and the codebase leave open. Adapt wording to the domain.

### Problem and why now
- What problem does this solve, and for whom? What happens today without it?
- What triggered this now (customer request, incident, deadline, strategy, competitor)?
- Is there evidence of the pain (tickets, metrics, interviews)? If none, it is recorded as `TBD`.

### Users and personas
- Who is the primary user? Who else is affected (admins, support, API consumers)?
- Do different roles see or do different things? What permissions exist?
- How technical are they, and what device or environment do they use?

### Goals and success metrics
- What outcome tells us this worked? Pick one primary metric.
- What is the baseline today, the target, and by when?
- How will it be measured (analytics event, DB query, survey, benchmark)?
- Is there a guardrail metric that must not get worse (latency, error rate, churn)?

### Scope and non-goals
- What is the smallest version that delivers value (the MVP cut)?
- What is explicitly not part of this work, even if related?
- What is deferred to a later phase?

### Experience and flows
- What is the main user journey, step by step?
- What should happen on errors, empty data, slow networks, or no permission?
- Are there designs, mockups, or an existing component library to follow?

### Constraints and tech stack
- Greenfield: any required or preferred language, framework, database, hosting? Any to avoid?
- Brownfield: confirm the detected stack; does this work introduce anything new (service, library, vendor)?
- Deadline, budget, or team size?
- Compliance or policy: personal data, payments, accessibility level, data residency, retention?
- Integrations: which external APIs or internal services does this touch?

### AI features (ask only when the product uses an LLM or ML model)
- What does the model do, and what are its inputs and outputs?
- How is output quality judged (eval set, human review, acceptance threshold)?
- What must the model never do (guardrails), and what happens on failure or low confidence?
- Cost or latency budget per request?

### Risks and rollout
- What is the riskiest assumption?
- Does this need a feature flag, staged rollout, data migration, or rollback plan?
- Who must sign off before release?

## Recommending well

A good recommendation:

- follows what the user already said and what the codebase already does,
- picks the smaller scope when in doubt,
- picks the boring, proven option for tech choices,
- states its reason in a few words.
