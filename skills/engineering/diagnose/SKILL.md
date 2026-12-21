---
name: diagnose
description: Diagnosis loop for hard bugs, flaky failures, and performance regressions — reproduce, minimise, hypothesise, instrument, and verify the fix. Use when asked to diagnose/debug something broken, throwing, flaky, or slow whose cause isn't obvious. Not for trivial typos/type errors, code review (review), or PostgreSQL-only tuning (postgres-engineering).
argument-hint: "[symptom, error, or perf issue]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# Diagnose

An evidence-driven discipline for hard bugs. Run every phase unless a fast-path below applies — and state any skipped phase explicitly.

When orienting to find the entry seam, read `GLOSSARY.md` (or `GLOSSARY-MAP.md`) and nearby ADRs if they exist.

## Fast-paths

Skip intermediate phases only when one of these holds (still complete Phase 1, Phase 5, and Phase 6):

- **`git bisect` isolated the commit**: your Phase 1 loop pinned a small offending commit whose diff directly explains the failure → skip Phases 2–4, confirm the causal chain, and fix.
- **Unambiguous defect**: the Phase 1 repro and stack trace already pinpoint the exact violated invariant with no competing explanations → skip Phases 2–4.
- **Already minimal**: the Phase 1 repro has nothing left to cut → state that in one line and skip Phase 2.

## Redact and workspace hygiene

This skill has you run commands, capture artifacts, and report outputs.

- **Redact every secret and PII first**: replace credentials, tokens, cookies, and personal data with `[REDACTED]` before showing output **or saving captured traces to disk**.
- Build loops against env vars so secrets stay in the environment rather than in scripts or transcripts. From captured artifacts, quote only the signal-carrying lines (drop auth headers).
- Write throwaway harnesses, captured traces, and customized HITL scripts to the OS temp directory (`$TMPDIR`, fallback `/tmp`; `%TEMP%` on Windows) — keep temporary debug artifacts out of the repo.
- If redacted output is not enough to diagnose the bug, say so and ask the user.

## Phase 1: Build a failing loop

**This is the skill.** Everything else consumes it. With a **tight** pass/fail signal that goes red on _this_ bug, bisection, hypothesis-testing, and instrumentation become mechanical. Without one, staring at code leads to guessing.

Spend disproportionate effort here. **Be aggressive. Be creative. Refuse to give up.**

### Ways to construct one (roughly in order)

1. **Failing test** at whatever seam reaches the bug: unit, integration, e2e.
2. **Curl / HTTP script** against a running dev server.
3. **CLI invocation** with a fixture input, diffing stdout against a known-good snapshot.
4. **Headless browser script** (Playwright / Puppeteer) driving the UI and asserting on DOM, console, or network.
5. **Replay a captured trace**: save a redacted network request, payload, or event log to `$TMPDIR` and replay it through the code path in isolation.
6. **Throwaway harness** in `$TMPDIR`: spin up a minimal subset of the system (one service, mocked deps) to exercise the bug path with one call.
7. **Property / fuzz loop**: for "sometimes wrong output", run 1000 seeded inputs to capture a failing seed.
8. **Differential loop**: run the same input through old vs new versions (or two configs) and diff outputs.
9. **Benchmark / profiling harness** *(performance regressions)*: fixed input scale, warmup, repeated iterations, and an explicit red/green threshold (p95 latency, CPU time, allocations, or query count) against a recorded baseline.
10. **HITL bash script** *(last resort)*: if a human must click, copy [scripts/hitl-loop.template.sh](scripts/hitl-loop.template.sh) to `$TMPDIR`, customize the prompts, and ask the **user** to run it in their terminal and return the captured output (or output file).

**Regression shortcut:** once you have a fast red/green command and a known-good commit or tag, run `git bisect run <cmd>` before theorising — it consumes your Phase 1 loop and often pinpoints the exact offending change.

### Tighten the loop

Treat the loop as a product. Once you have _a_ loop, tighten it:

- **Faster**: cache setup, skip unrelated init, narrow test scope.
- **Sharper**: assert the exact symptom, not "didn't crash".
- **More deterministic**: pin time, seed RNG, isolate filesystem, freeze network.
- **Environment parity**: if a reported bug won't reproduce locally, check runtime/dependency versions, stale build artifacts, caches, and env vars before assuming the report is wrong.

A 30-second flaky loop is barely better than no loop; a 2-second deterministic one is a debugging superpower.

### Non-deterministic bugs

The goal is not a clean single-shot repro, but a **high reproduction rate**. Loop the trigger 100×, parallelise, add load, narrow timing windows, or inject temporary sleeps. Record the baseline rate (e.g., `14/50 failed`). A 50% flake is debuggable; 1% is not.

### When you genuinely cannot build a loop

Stop and say so explicitly. List what you tried. Ask the user for: (a) access to an environment that reproduces it, (b) a redacted captured artifact (HAR, log dump, core dump, profiler trace, timestamped recording), or (c) permission to add minimal, low-risk production instrumentation.

If a live repro remains impossible even with user help (e.g., prod-only incident with only logs or a core dump), explicitly enter **no-loop static mode**: anchor every hypothesis to concrete evidence in the artifact, prefer shipping targeted read-only observability over speculative fixes, and **never claim a fix is verified without a repro**.

### Completion criterion: one command that goes red

Phase 1 is done when you can name **one command** you have **already run at least once** (show the invocation and redacted output) that is:

- [ ] **Red on the user's exact symptom**: drives the real bug path and reproduces the failure mode the user described (not a nearby or setup error); exact symptom recorded (error message, wrong output, timing baseline, or flake rate).
- [ ] **Repeatable**: same red verdict across runs (or a recorded, debuggable flake rate).
- [ ] **Fast**: seconds, not minutes.
- [ ] **Unattended**: runnable by the agent (or structured via the user's terminal with [scripts/hitl-loop.template.sh](scripts/hitl-loop.template.sh) as a last resort).

Read only enough code in Phase 1 to locate the entry seam and build this command. If you catch yourself reading code to theorise about root cause or propose fixes before this command goes red, **stop**.

## Phase 2: Minimise

Shrink the red repro to the **smallest scenario that still produces the same failure**. Cut inputs, callers, config, data, and steps **one at a time**, re-running the loop after each cut, and keep only what is load-bearing.

A minimal repro shrinks the hypothesis space in Phase 3 and becomes the clean regression test in Phase 5.

**Performance and concurrency exception:** do not shrink away load-bearing scale or concurrency (cutting `N` from 10,000 to 5 hides an `O(n²)` regression or race). Strip orthogonal layers (middleware, unrelated code paths, extra config) while keeping scale or concurrency just above the threshold where the symptom cleanly separates from baseline.

Done when removing any remaining element makes the loop go green (or eliminates the regression/flake). Keep the original un-minimised Phase 1 command for final verification in Phase 5.

## Phase 3: Hypothesise

**Performance branch:** before listing hypotheses, capture a profile (CPU/memory flamegraph, profiler trace, or query plan) on the minimised repro. Never guess where time or memory goes — profile first, then hypothesise _why_ the hot spot is hot.

Generate **3–5 ranked hypotheses** before testing any of them. Single-hypothesis generation anchors on the first plausible idea.

Each hypothesis must be **falsifiable** with an explicit prediction:

- **Interventional**: "If `<X>` is the cause, then changing `<Y>` will make the bug disappear / changing `<Z>` will make it worse."
- **Observational**: "If `<X>` is the cause, then inspecting `<P>` at `<boundary>` will show `<A>` instead of `<B>`."

If you cannot state a concrete prediction, it is a vibe — sharpen or discard it.

**Share the ranked list before probing.** State the list clearly so the user can re-rank or rule out hypotheses from domain knowledge. Proceed directly to testing #1 unless probing is destructive, expensive, touches a shared environment, or depends on user-only context — in those cases, pause and ask first.

## Phase 4: Instrument and isolate

Every probe must map to a specific Phase 3 prediction. **Change one variable at a time.**

Tool preference:

1. **Non-interactive inspection** (batch debugger, REPL one-liner, or targeted test assertion) when supported. Avoid launching interactive debuggers (`pdb`, `node inspect`) in non-interactive shells where they hang.
2. **Targeted boundary logs** that distinguish hypotheses. Write debug output to `stderr` (or a file in `$TMPDIR`) so it never corrupts `stdout` or snapshot-diff loops.
3. Never "log everything and grep".

**Tag every temporary debug log** with a session-unique prefix, e.g. `[DEBUG-a4f2]`. Cleanup becomes a single grep. Untagged logs survive; tagged logs die.

**Falsification and loop-back:** when a probe refutes a hypothesis, record it as **ruled out** (with the observed output) so you do not re-test it, update your model, and test the next hypothesis. If all hypotheses are refuted — or a probe reveals an unexpected layer — loop back to Phase 3 with the new evidence. Watch for **compound causes** where fixing one factor only shifts or partially reduces the failure.

### Completion criterion: proven causal chain

Do not move to Phase 5 until observed probe output confirms the full causal chain (`trigger → violated invariant → observed symptom`). If your planned fix only masks the symptom (`?.`, `try/catch`, arbitrary retry/sleep) without explaining why the invariant broke, keep digging.

## Phase 5: Fix and regression test

Write the regression test **before the fix** whenever a **correct seam** exists.

A correct seam exercises the **real bug pattern** as it occurs at the call site. An overly narrow or over-mocked seam (single-caller unit test for a multi-caller race; mocks that hide the broken interaction) gives false confidence.

- **Performance regressions:** prefer a deterministic proxy assertion (query count, allocation count, call count, algorithmic bound) over a wall-clock timeout that flakes in CI.
- **No correct seam exists:** that itself is an architectural finding. Record why the current boundary prevents locking the bug down (to report in Phase 6), then follow Steps 3, 5, and 6 below.

Steps:

1. *(When a correct seam exists)* Turn the minimised repro into a failing test at that seam.
2. *(When a correct seam exists)* Run it and confirm it fails **for the exact target symptom** (not a setup, import, or assertion error). If you temporarily mutate code or a fixture to prove the test catches the bug, `diff` to verify the mutation landed and revert it before proceeding.
3. **Apply the minimal root-cause fix.** Check nearby callers and sibling modules for the same bug pattern (fix if in scope, otherwise note in your summary).
4. *(When a correct seam exists)* Run the regression test and watch it pass.
5. **Re-run the original (un-minimised) Phase 1 loop**:
   - **Deterministic bug**: original loop passes.
   - **Non-deterministic bug**: remove temporary sleeps/hacks from production code, verify **0 failures across N runs** matching or exceeding the Phase 1 stress multiplier (e.g., `14/50 → 0/200`), and verify clean under normal execution.
   - **Performance regression**: re-run the Phase 1 benchmark under identical conditions and report before/after numbers.
6. **Run the relevant existing test suite and typecheck/build** to verify the fix introduces no regressions.

## Phase 6: Cleanup and report

Required before declaring done:

- [ ] Original Phase 1 repro passes (with before/after metrics for perf, or `0/N` stress run for flaky bugs)
- [ ] Regression test passes — or absence of a testable seam is documented in the final summary (and PR/issue if applicable)
- [ ] Existing relevant tests and typecheck/build pass
- [ ] All `[DEBUG-...]` instrumentation removed (`grep` the prefix)
- [ ] `git status` and `git diff` reviewed clean: no leftover sleeps, stress loops, pinned seeds/clocks, temporary config tweaks, or untracked debug/trace files in the repo
- [ ] Throwaway harnesses and captured traces in `$TMPDIR` deleted (or explicitly noted if kept for the user)
- [ ] Final summary states the **confirmed root cause**, notable ruled-out hypotheses, and redacted verification output (and if creating a commit or PR, include the confirmed root cause in the commit / PR message)
