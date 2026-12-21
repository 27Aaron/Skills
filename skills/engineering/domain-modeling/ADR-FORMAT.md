# ADR Format

Follow the repo's existing ADR directory and convention if one exists (e.g., `adr/`, `docs/adrs/`, `docs/architecture/decisions/`). Otherwise default to `docs/adr/` for system-wide decisions — and in multi-context repos (`GLOSSARY-MAP.md`), `src/<context>/docs/adr/` for context-specific decisions. Use sequential numbering per directory: `0001-slug.md`, `0002-slug.md`, etc.

Confirm with the user before creating an ADR directory for the first time.

## Template

```md
# {Short title of the decision}

Date: YYYY-MM-DD

{1-3 sentences: what's the context, what did we decide, and why.}
```

That's it. An ADR can be a single paragraph. The value is recording *that* a decision was made, *when* its constraints held, and *why* — not filling out boilerplate sections.

## Optional sections

Only include these when they add genuine value. Most ADRs won't need them.

- **Considered Options**: only when rejected alternatives are worth remembering
- **Consequences**: only when non-obvious downstream effects need to be called out

## When a decision changes

The code says _what_ the app does and stays the source of truth for it; an ADR adds _why_. Follow the repo's existing ADR lifecycle if present. Otherwise, when the code moves on from an ADR:

1. Write a new ADR for the new decision, listing the old approach under **Considered Options** (*"we did this, and dropped it, because…"*).
2. Mark the old ADR `Status: Superseded by <NNNN-slug>` right under its date so existing code comments, PRs, and doc links don't break. Only delete an old ADR if nothing references it and the user explicitly prefers deletion.

## Numbering

Scan the target ADR directory (and check `git log --diff-filter=D -- <adr-dir>` if ADRs were ever deleted) for the highest issued number and increment by one. Never reuse a previously issued ADR number.

## When to offer an ADR

All three of these must be true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will look at the code and wonder "why on earth did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If a decision is easy to reverse, skip it — you'll just reverse it. If it's not surprising, nobody will wonder why. If there was no real alternative, there's nothing to record beyond "we did the obvious thing."

### What qualifies

- **Architectural shape.** "We're using a monorepo." "The write model is event-sourced, the read model is projected into Postgres."
- **Integration patterns between contexts.** "Ordering and Billing communicate via domain events, not synchronous HTTP."
- **Technology choices that carry lock-in.** Database, message bus, auth provider, deployment target — not every library, just ones that would take a quarter to swap out.
- **Boundary and scope decisions.** "Customer data is owned by the Customer context; other contexts reference it by ID only." Explicit no-s are as valuable as yes-s.
- **Deliberate deviations from the obvious path.** "We're using manual SQL instead of an ORM because X." Stops the next engineer from "fixing" something deliberate.
- **Constraints not visible in the code.** "We can't use AWS because of compliance requirements." "Response times must be under 200ms because of the partner API contract."
- **Rejected alternatives when the rejection is non-obvious.** If you considered GraphQL and picked REST for subtle reasons, record it so nobody re-proposes GraphQL in six months.

### What does NOT qualify

- **Reversible tooling or style choices**: formatter config, minor helper libraries, naming conventions (put those in `CONTRIBUTING.md` or linter config).
- **Routine bug fixes or incremental features** that follow the existing architecture.
- **Obvious single-option work** where no real trade-off existed.
