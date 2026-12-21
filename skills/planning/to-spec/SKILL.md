---
name: to-spec
description: "Turn the current conversation into a spec and publish it to the issue tracker or local markdown: no interview, just synthesis of settled decisions."
argument-hint: "[topic, local notes, or #issue]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# To Spec

Turn the current conversation context and codebase understanding into a **spec** — a durable decision record for multi-session work. Do **not** interview the user; synthesize what is already settled. (If the whole change fits cleanly in one session, tell the user they can skip the spec and proceed straight to implementation.)

**Where it goes:** publish to the repo's issue tracker (GitHub Issues via `gh` by default, or GitLab/Linear if the repo uses one) or to local markdown at `.scratch/<feature-slug>/spec.md`. Confirm the target destination with the user before creating any remote issue — and in a git fork, check `gh repo view --json nameWithOwner` first so you never file into an upstream repo by mistake.

## Process

1. **Gather context and explore the repo.** If the user passed a reference (a file path, issue number, or URL), fetch and read its full body and comments first. Explore the codebase if you haven't already. Read `GLOSSARY.md` / `GLOSSARY-MAP.md` and any ADRs in the area (e.g., `docs/adr/` or the repo's existing ADR directory); use the project's domain vocabulary throughout and cite respected ADR IDs rather than re-litigating them.

2. **Sketch testing seams and confirm destination.** Identify the **seams** (module interfaces / boundaries) at which the feature will be tested, and how cross-seam dependencies will be handled (`in-process`, `local-substitutable`, `ports & adapters`, or `mock` per `codebase-design`). Prefer existing seams over new ones, pick the highest seam possible, and keep the seam count minimal — the ideal number is one.

   Check with the user that:
   - These testing seams match their expectations, and
   - The publish destination (specific repo issue tracker vs `.scratch/<feature-slug>/spec.md`) is right.

3. **Write and publish the spec.** Record **only** decisions actually made — never invent requirements or defaults to pad a section; list genuine unresolved items explicitly under `## Further Notes` rather than guessing. Preserve exact constraints from the conversation (ordering guarantees, edge-case rules, negative requirements, numeric defaults) without softening them into vague prose.

   When publishing to a remote tracker, check existing labels before applying any (do not pass a non-existent label that fails issue creation). Avoid applying `ready-for-agent` to a parent spec if AFK agents poll that label — reserve `ready-for-agent` for the sliced implementation tickets from `to-tickets` so an agent doesn't try to build the entire multi-session spec in one run.

   Print the published URL or file path. If slicing into tickets next, recommend running `to-tickets` in the **same conversation** before clearing or compacting so the full spec stays in context without tracker truncation.

<spec-template>

## Problem Statement

The problem being solved, from the user's or caller's perspective.

## Solution

The settled solution, from the user's or caller's perspective.

## User Stories

*(For user-facing features: a thorough, numbered list covering every discussed actor, flow, and edge case without filler padding. For internal refactors, infra, or module-boundary work where user stories would be artificial, replace this section with `## Behavioral Invariants & Caller Contracts`.)*

1. As an `<actor>`, I want `<capability>`, so that `<benefit>`

<user-story-example>
1. As a mobile bank customer, I want to see the balance on my accounts, so that I can make better-informed spending decisions
</user-story-example>

## Implementation Decisions

Settled technical decisions, preserving exact constraints (ordering guarantees, negative requirements, numeric defaults) and citing any respected ADRs:

- Modules or subsystems to build or modify
- Interfaces, ports, and contracts to introduce or change
- Technical clarifications and architectural choices
- Schema changes, API contracts, and key interactions

Do **not** include volatile file paths or raw code snippets — they go stale fast.

**Exception:** if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline the decision-rich core and note briefly that it came from a prototype (plus a pointer to its `prototype/<name>` branch if archived).

## Testing Decisions

- Agreed testing **seams** and dependency strategy (`in-process`, `local-substitutable`, `ports & adapters`, `mock`)
- What makes a good test here (verify external behavior through the seam, not implementation details)
- Which modules or behaviors will be tested, and prior art in the codebase (existing test patterns to follow)

## Out of Scope

Concrete items explicitly deferred or refused during discussion.

## Further Notes

Related issues, ADR references, open follow-ups (if any), or handoff context.

</spec-template>
