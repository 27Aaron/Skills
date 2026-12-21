---
name: tdd
description: Test-driven development for features (vertical red → green slices) and bug fixes (focused failing regression tests). Covers test seams, anti-patterns, mocking boundaries, and pragmatic fallbacks when a test is impractical. Not for diagnosing unknown root causes (diagnose) or code review (review).
argument-hint: "[feature, bug, or test target]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# Test-Driven Development

Make the desired or broken behavior executable **before** changing production code. Every section below applies during each cycle — consult them before writing a test, not after.

When orienting in the codebase, read `GLOSSARY.md` (or `GLOSSARY-MAP.md`) so test names and interfaces match the project's domain language, and respect nearby ADRs.

## What a good test is

Tests verify observable behavior through public interfaces, not implementation details. Code can change entirely; tests shouldn't. A good test reads like a specification ("user can checkout with valid cart"), locks down behavior callers care about, and survives internal refactors.

See [tests.md](tests.md) for concrete good/bad examples and [mocking.md](mocking.md) for boundary mocking guidelines.

## Seams: where tests go

A **seam** is the public boundary where you observe behavior without reaching inside. Tests live at seams, never against internals.

- **New features or multi-slice work:** before writing any test, list the proposed seams — each with a one-line note on what it catches and what it misses — and confirm them with the user. Focus testing effort on critical paths and complex logic rather than every edge case.
- **Focused bug fixes:** prefer the narrowest existing unit, component, or integration test seam already used for that code path. Only stop to confirm when the right seam is unclear, expensive, or requires introducing a new boundary.
- **Interface shape in question?** Consult the `codebase-design` skill (via your Skill tool, or by reading `codebase-design/SKILL.md` and `codebase-design/DEEPENING.md`) for the shared vocabulary (**module**, **interface**, **port**, **depth**, **seam**, **adapter**, **leverage**, **locality**) and dependency categories. Treat it as a reference, not a separate session.

## The loop

Work in **vertical slices** — one seam, one test, one minimal implementation, repeat:

1. **Choose the slice.** Name the single observable behavior (feature slice) or broken contract (bug fix) this cycle locks down.
2. **Write one failing test first.** Encode the intended behavior from an independent source of truth (spec, worked example, known-good literal) — never mirror the implementation.
3. **Run it and verify the red.** Confirm the test fails **for the intended reason**. If it passes immediately, or fails for an unrelated setup, import, or syntax error, fix the test or reproduction before editing production code.
4. **Write the minimal code to go green.** Only enough production code to pass this test while preserving nearby contracts. Do not anticipate future slices or add speculative features.
5. **Re-run to confirm green** (the new test plus relevant nearby tests).
6. **Refactor only on green.** Keep cleanup inside a slice minimal and behavior-preserving, re-running tests to stay green. Larger structural refactors belong to a dedicated refactoring pass (use `improve-architecture` or `codebase-design` to design it, then `review` to verify the diff), not mixed into a red step.

## When a failing test is impractical

**Prefer no new test over a bad test.** Do not force a new test when the only available path requires broad harness setup, brittle mocks, slow end-to-end infrastructure, production-only state, vague reproduction steps, or large unrelated fixture churn.

A bad test is one that mostly tests mocks, encodes implementation details, depends on timing or unrelated global state, costs expensive infrastructure for a small change, or would be deleted right after proving the fix.

When a test is genuinely impractical, stop and use the closest executable verification instead (a targeted script, reproduction command, browser check, snapshot diff, or focused integration run) and state clearly why no permanent test was added.

## Anti-patterns

- **Implementation-coupled:** mocks internal collaborators, tests private methods, asserts call counts/order, or verifies through a side channel (querying the DB directly instead of reading through the interface). Tell: refactoring without behavior change breaks the test.
- **Tautological:** recomputes the expected value the same way the code does (`expect(add(a, b)).toBe(a + b)` or asserting a constant equals itself), so it passes by construction. Expected values must come from an independent source of truth.
- **Mock drift:** a boundary mock returns, throws, or writes something the real dependency never would, or always succeeds while hiding real refusal, timeout, cancellation, or permission semantics. Anchor mocks on recorded responses, official docs/types, or contract tests, and include both allow and deny cases.
- **Horizontal slicing:** writing all tests upfront before any implementation. Bulk tests verify _imagined_ shape rather than real behavior, go insensitive to real changes, and lock in premature structure. Each vertical slice should act as a **tracer bullet** informed by the previous cycle.

## Guardrails

- Never edit tests merely to match a wrong implementation.
- Never weaken existing assertions unless the expected behavior genuinely changed and the reason is stated.
- Keep bug-fix tests tightly scoped to the bug — avoid unrelated fixture churn or broad coverage expansion; land the focused regression path first before adding sibling coverage.
- For flaky or timing-sensitive bugs, make the test deterministic (pin clocks, seed RNG, control concurrency) and document the invariant being locked down.

## Final response

Report the **evidence**, not just the outcome:

- Name the failing-before test (or executable check) and the exact failure it produced.
- Name the passing-after run and any nearby regression tests or typechecks executed.
- If failing-before evidence or a permanent test could not be added, state why and describe the closest verification used instead.
