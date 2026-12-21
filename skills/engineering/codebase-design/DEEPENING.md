# Deepening

How to deepen a cluster of shallow modules safely, given its dependencies. Assumes the vocabulary in [SKILL.md](SKILL.md): **module**, **interface**, **port**, **seam**, **adapter**.

## Dependency categories

When assessing a candidate for deepening, classify its dependencies. The category determines whether a port is justified and how the deepened module is tested across its seam.

### 1. In-process

Pure computation, in-memory state, no I/O. Deepenable whenever the modules change together and share domain cohesion (see _When not to deepen_ in [SKILL.md](SKILL.md)): merge the modules and test through the new interface directly. No port or adapter needed.

### 2. Local-substitutable

Dependencies that have faithful local test stand-ins (PGLite / test Postgres, temporary filesystem). Deepenable when the stand-in exists. The deepened module is tested against the stand-in running in the test suite. Any seam is internal; no port at the module's external interface.

### 3. Remote but owned (Ports & Adapters)

Your own services across a network (microservices, internal APIs, queues). Define a **port** at the dependency seam. The deep module owns the logic; the transport is injected as an **adapter**. Tests use an in-memory adapter; production uses an HTTP/gRPC/queue adapter.

Recommendation shape: *"Define a port at the seam, implement an HTTP adapter for production and an in-memory adapter for testing, so the logic sits in one deep module even though it's deployed across a network."*

### 4. True external (Mock)

Third-party services (Stripe, Twilio, etc.) you don't control, plus system clock/RNG. The deepened module accepts the external dependency through an injected **port**; tests provide a mock adapter anchored to real docs/types/responses and mirroring real refusal, timeout, and cancellation constraints (see [../tdd/mocking.md](../tdd/mocking.md)).

## Seam discipline

- **One adapter means a hypothetical seam. Two adapters means a real one.** Introduce a port only when at least two adapters are genuinely justified: either Categories 3 and 4 (production + test adapter because the real dependency cannot run in-process or via a local stand-in), or when production itself requires multiple real adapters (e.g., S3 and local disk). For Categories 1 and 2, "just for tests" does not justify a port — a single-adapter seam is pure indirection.
- **Internal seams vs external seams.** A deep module can have internal seams (private to its implementation) as well as the external seam at its interface. Don't expose internal seams through the interface just because tests use them.

## Testing strategy: replace, don't layer

- **Green before delete:** write and pass the new tests at the deepened module's interface first — confirming every preserved behavior and edge case is covered — then delete the obsolete shallow-module tests.
- **Delete wiring tests, keep justified algorithm tests:** pass-through and wiring unit tests on deleted shallow modules become waste and should be removed. Keep focused internal tests only for genuinely complex pure algorithms (e.g., parsers, schedulers) whose combinatorial edge cases are awkward to drive through the outer interface.
- **The interface is the test surface:** tests assert on observable outcomes through the interface, not internal state, and survive internal refactors. If a test breaks when only the implementation changes, it is testing past the interface.
