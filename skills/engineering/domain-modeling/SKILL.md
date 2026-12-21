---
name: domain-modeling
description: Actively build and sharpen a project's domain model — challenge terminology, probe edge-case scenarios, maintain GLOSSARY.md / GLOSSARY-MAP.md, and record lightweight ADRs. Use when defining domain terms, writing or editing a glossary, or recording/superseding an ADR. Not for merely reading an existing glossary while coding, writing product specs (to-spec), or running architecture scans (improve-architecture).
metadata:
  author: Aaron
  version: "2.0.0"
---

# Domain Modeling

Actively build and sharpen the project's domain model as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. (Merely *reading* `GLOSSARY.md` for vocabulary is not this skill — that's a one-line habit any skill can do. This skill is for when you're changing the model, not just consuming it.)

## File structure

Follow the repo's existing glossary or ADR paths first (e.g., `docs/glossary.md`, `adr/`, `docs/adrs/`, `docs/architecture/decisions/`). When none exist, default to a single [bounded context](https://martinfowler.com/bliki/BoundedContext.html):

```text
/
├── GLOSSARY.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

If a `GLOSSARY-MAP.md` exists at the root, the repo has multiple contexts. The map points to where each context lives:

```text
/
├── GLOSSARY-MAP.md
├── docs/
│   └── adr/                          ← system-wide decisions
├── src/
│   ├── ordering/
│   │   ├── GLOSSARY.md
│   │   └── docs/adr/                 ← context-specific decisions
│   └── billing/
│       ├── GLOSSARY.md
│       └── docs/adr/
```

**When to split into multiple contexts:** stay single-context until the *same word legitimately means two different things* in different areas of the codebase (e.g., `Order` in Ordering vs Fulfillment) and forcing one global definition distorts the model.

**Create files lazily, and confirm first-time creation:** update an existing `GLOSSARY.md` or ADR directory inline as decisions land. If the repo has no glossary or ADR directory yet, confirm with the user before creating the first one.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`, call it out immediately: *"Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"*

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term: *"You're saying 'account' — do you mean the Customer or the User? Those are different things."*

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force precision about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. Surface contradictions: *"Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"* If the user confirms the domain model is right and the code is stale, record the canonical term in `GLOSSARY.md` and note the code drift for follow-up — do **not** rename production symbols mid-session unless asked.

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there — don't batch updates up. Follow [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

- Keep `GLOSSARY.md` completely free of implementation details, specs, scratch notes, or architecture decisions. It is a glossary and nothing else.
- When renaming or retiring an existing term, update `**Bold**` cross-references across the glossary and move the retired name into `_Avoid_`.

### Offer ADRs sparingly

Only offer to create an ADR when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. Follow [ADR-FORMAT.md](./ADR-FORMAT.md).
