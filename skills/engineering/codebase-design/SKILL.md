---
name: codebase-design
description: Shared vocabulary and principles for designing deep modules — module depth, seams, ports, adapters, dependency categories, and design-it-twice interface exploration. Use when designing or improving a module's interface, deciding where a seam goes, or making code more testable and AI-navigable. Not for full-repo HTML architecture scans (improve-architecture) or test-first implementation loops (tdd).
metadata:
  author: Aaron
  version: "2.0.0"
---

# Codebase Design

Design **deep modules**: substantial behaviour behind a small interface, placed at a clean seam, testable through that interface. Use this language and these principles wherever code is being designed or restructured. The aim is leverage for callers, locality for maintainers, and testability for everyone.

## Glossary

Use these terms exactly: don't substitute "component," "service," "API," or "boundary." Consistent language is the whole point.

**Module**: anything with an interface and an implementation. Deliberately scale-agnostic: a function, class, package, or tier-spanning slice. _Avoid_: unit, component, service.

**Interface**: everything a caller must know to use the module correctly: the type signature, plus invariants, ordering constraints, error modes, required configuration, and performance characteristics. _Avoid_: API, signature (too narrow — they refer only to the type-level surface).

**Port**: an outgoing interface a module defines at a dependency seam for an **adapter** to satisfy (distinct from the module's incoming **interface** used by callers). Only justified when two or more adapters exist.

**Implementation**: what's inside a module, its body of code. Distinct from **Adapter**: a thing can be a small adapter with a large implementation (a Postgres repo) or a large adapter with a small implementation (an in-memory fake). Reach for "adapter" when the seam is the topic; "implementation" otherwise.

**Depth**: leverage at the interface. The amount of behaviour and complexity a caller (or test) exercises per unit of interface they have to learn. A module is **deep** when substantial capability sits behind a small interface, **shallow** when the interface is nearly as complex as the implementation.

**Seam** _(Michael Feathers)_: a place where you can alter behaviour without editing in that place; the *location* at which an interface or port lives. Where to put the seam is its own design decision, distinct from what goes behind it. _Avoid_: boundary (overloaded with DDD's bounded context).

**Adapter**: a concrete thing that satisfies an interface or port at a seam. Describes *role* (what slot it fills), not substance (what's inside).

**Leverage**: what callers get from depth. More capability per unit of interface they learn. One implementation pays back across N call sites and M tests.

**Locality**: what maintainers get from depth. Change, bugs, knowledge, and verification concentrate in one place rather than spreading across callers. Fix once, fixed everywhere.

## Deep vs shallow

**Deep module** = small interface + substantial behaviour and complexity absorbed inside:

```text
┌─────────────────────┐
│   Small Interface   │  ← Few methods, simple params, clear invariants
├─────────────────────┤
│                     │
│  Deep Implementation│  ← Complex logic hidden
│                     │
└─────────────────────┘
```

**Shallow module** = large interface + thin implementation (avoid):

```text
┌─────────────────────────────────┐
│       Large Interface           │  ← Many methods, leaky params/flags
├─────────────────────────────────┤
│  Thin Implementation            │  ← Just passes through
└─────────────────────────────────┘
```

When designing an interface, ask:

- Can I reduce the number of methods?
- Can I simplify the parameters and make illegal states or ordering unrepresentable?
- Can I absorb more accidental complexity inside without conflating unrelated responsibilities?

## Principles

- **Depth is a property of the interface, not the implementation.** A deep module can be internally composed of small, swappable parts; they just aren't part of the interface. A module can have **internal seams** (private to its implementation) as well as the **external seam** at its interface.
- **The deletion test.** Imagine deleting the module (absorbing it into its caller or a deeper module). If complexity vanishes, it was a pass-through. If complexity reappears duplicated across N callers, it was earning its keep.
- **The interface is the test surface.** Callers and tests cross the same seam. If you want to test *past* the interface, the module is probably the wrong shape.
- **One adapter means a hypothetical seam. Two adapters means a real one.** Don't introduce a port or seam unless something actually varies across it — "production + test" only counts for dependencies that can't run in-process or via a local stand-in (see [DEEPENING.md](DEEPENING.md)).

## When not to deepen

Depth concentrates *related* complexity; avoid these false-depth traps:

- **God modules (false unification):** do not merge modules that change for independent reasons, serve unrelated domains, or cross a trust, security, or deployment division.
- **Options-bag / mode-flag collapse:** replacing 10 methods with one `run(mode, options)` taking 20 interacting flags does *not* shrink the interface — callers still have to learn every flag combination and error mode.
- **Test-only seams for in-process code:** introducing ports and mock adapters around pure in-process or local-substitutable code adds indirection without earning a real seam.

## Designing for testability

Good interfaces make testing natural:

1. **Accept real cross-seam dependencies, don't construct them inside.** (For remote owned services and true external services — see [DEEPENING.md](DEEPENING.md).)

   ```typescript
   // Testable
   function processOrder(order: Order, paymentGateway: PaymentGateway): Promise<Receipt> {}

   // Hard to test
   function processOrder(order: Order): Promise<Receipt> {
     const gateway = new StripeGateway();
   }
   ```

2. **Prefer explicit return values over hidden in-place mutation.** Keep pure domain decisions explicit inside the deep module and isolate I/O behind real seams — without shattering the module into shallow pure helpers that scatter orchestration across callers.

   ```typescript
   // Testable
   function calculateDiscount(cart: Cart): Discount {}

   // Hard to test (mutates caller state implicitly)
   function applyDiscount(cart: Cart): void {
     cart.total -= computeDiscount(cart);
   }
   ```

3. **Small surface area.** Fewer methods = fewer tests needed. Fewer params = simpler test setup and fewer invalid combinations.

## Relationships

- A **Module** exposes one incoming **Interface** to callers and tests, and may declare outgoing **Ports** at dependency **Seams**.
- **Depth** is a property of a **Module**, measured by capability per unit of **Interface**.
- A **Seam** is where an **Interface** or **Port** lives.
- An **Adapter** sits at a **Seam** and satisfies the **Port** or **Interface**.
- **Depth** produces **Leverage** for callers and **Locality** for maintainers.

## Rejected framings

- **Depth as ratio of implementation-lines to interface-lines** (Ousterhout): rewards padding the implementation. We use depth-as-leverage instead.
- **"Interface" as the TypeScript `interface` keyword or a class's public methods**: too narrow — interface here includes every fact a caller must know.
- **"Boundary"**: overloaded with DDD's bounded context. Say **seam** or **interface**.

## Going deeper

- **Deepening a cluster given its dependencies**, see [DEEPENING.md](DEEPENING.md): dependency categories, seam discipline, and replace-don't-layer testing.
- **Exploring alternative interfaces**, see [DESIGN-IT-TWICE.md](DESIGN-IT-TWICE.md): spin up parallel read-only sub-agents to design the interface several radically different ways, then compare on depth, locality, seam placement, misuse resistance, and migration cost.
