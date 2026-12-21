# GLOSSARY.md Format

## Structure

Use `###` term headings so each term renders cleanly in every Markdown viewer and gets a linkable anchor (`#order`, `#invoice`):

```md
# {Context Name}

{One or two sentence description of what this context is and why it exists.}

## Language

### Order

{One or two sentence description of what an Order is.}

_Avoid_: Purchase, transaction

### Invoice

A request for payment for an **Order**, sent to its **Customer** after delivery.

_Avoid_: Bill, payment request

### Customer

A person or organization that places an **Order**.

_Avoid_: Client, buyer, account
```

## Rules

- **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others under `_Avoid_`.
- **Keep definitions tight.** One or two sentences max. Define what it IS, not how it is implemented.
- **Bold other glossary terms inside a definition.** When a definition mentions another term, write it as `**Order**` and let the surrounding sentence express how the two relate.
- **Only include terms specific to this project's context.** General programming concepts (timeouts, error types, utility patterns) don't belong even if the project uses them heavily. Ask: is this unique to this domain, or general programming? Only the former belongs.
- **Keep cross-references synced.** When renaming or retiring a term, update `**Bold**` references across the glossary and move the old name into `_Avoid_`.
- **Group terms under subheadings** when natural clusters emerge. If all terms belong to one cohesive area, a flat list under `## Language` is fine.

## Single vs multi-context repos

**Single context (most repos):** one `GLOSSARY.md` at the repo root (or the repo's existing glossary path).

**Multiple contexts:** introduce a root `GLOSSARY-MAP.md` when the *same word legitimately means different things* in different areas of the codebase. The map lists each context, where its glossary lives, and how contexts relate:

```md
# Glossary Map

## Contexts

- [Ordering](./src/ordering/GLOSSARY.md): receives and tracks customer orders
- [Billing](./src/billing/GLOSSARY.md): generates invoices and processes payments
- [Fulfillment](./src/fulfillment/GLOSSARY.md): manages warehouse picking and shipping

## Relationships

- **Ordering → Fulfillment**: Ordering emits `OrderPlaced` events; Fulfillment consumes them to start picking
- **Fulfillment → Billing**: Fulfillment emits `ShipmentDispatched` events; Billing consumes them to generate invoices
- **Ordering ↔ Billing**: Shared types for `CustomerId` and `Money`
```

Inference order:

- If `GLOSSARY-MAP.md` exists, read it to find the relevant context (if unclear, ask).
- Else if an existing glossary (`GLOSSARY.md` or a repo-specific path like `docs/glossary.md`) exists, treat as single context.
- Else confirm with the user before creating a root `GLOSSARY.md` when the first term is resolved.
