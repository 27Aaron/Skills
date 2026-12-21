# Blind Spots

Directions where review attention systematically fails, each with the case that established it. They are directions, not a checklist — reasoning is the main force, this map covers the known blind spots, and a spot outside the map is still worth reporting.

## The two anti-patterns

- **A — assertion from impression (PR#26).** A major finding from remembered library behavior: "ClickHouse naive datetime parses in the server timezone." The column was `DateTime64(3,'UTC')`, two minutes away in `migrations.rs`. → the evidence gate: look it up, cite it, or downgrade.
- **B — single-dimension false confidence (PR#2984).** Evidence was taken, but the wrong property: the call chain exists, the unwrap terminates — while the callee's early return, its write to shared state, and the dispatch semantics went unread. More hidden than A, because the act of checking anesthetizes. → the counterargument test, and a second look.

## Map

| Blind spot | Symptom (case) | Countermeasure |
| --- | --- | --- |
| Depth | Stopped at `healthCheck → provider.HealthCheck`; never read `check()`'s `if len(proxies)==0 return` (PR#2984) | Read the callee's body; counterargument question 2 |
| Writes | Proved `Unwrap` doesn't dereference; missed `findAliveProxy`'s `f.selected=""` store (PR#2984) | Trace assignments to external state |
| Language semantics | Suggested a `GroupBase` helper; Go embedding binds statically and skips the `URLTest` override (PR#2984) | Counterargument question 3 |
| Confidence | Claimed "two bugs correctly fixed" with no tool output behind it (PR#2984) | Demand the output and `file:line` |
| Breadth | The visible surface covered; the deep semantics not | The map plus a second view |
| Config-axis gap | Production defaulted tun MTU to 9000 while every TCP test fixture used ≤1500 or symmetric MTU; all tests passed while 1512-byte DF packets blackholed on 1500 LANs (mipstack MSS) | Diff fixture vs production defaults across the 7 config axes; declare uncovered axes out of scope |
| Self-consistent comment | `tcp.go` comment documented the wrong MSS subtraction as design intent, making buggy code look self-consistent until checked against RFC 6691 and Linux `tcp_current_mss` | Treat local comments as hypotheses; verify peer-visible/wire numbers against external spec or reference code |
| Unconsumed copy | Rules were edited in `agents/*.md` while the runtime actually loaded persona snapshots embedded in `agent.cordis.yml` — zero runtime effect despite passing edits | For any doc/snapshot, schema/migration, or template/output pair, verify which copy is actually consumed |
| Defect-shaped fix | Fixed peer MSS by symmetrically mirroring the buggy `subtract-then-clamp` order, letting the minimum-MSS floor push options back over the peer limit; RFC 9293 / Linux `tcp_output.c` clamp first, then subtract options | When a semantic fix wraps or mirrors the buggy expression, check whether operation order is part of the bug; anchor on spec, reference, or wire bytes |
| Unbounded blocklist | Webhook delimiter guard patched NFKC + invisible-char strip, leaving 117 homoglyph bypasses across 12 token positions; replaced with a per-decision 64-bit random nonce | Ask if the failure surface is finite or infinite; replace open-ended blacklists with structural closure (nonces, byte-level escaping, default-deny) |
| Cargo-cult | A best practice whose premise (scale, churn, domain) isn't met | The framework three questions |
| Undocumented departure | Laziness sold as an architecture decision | Search ADR / comment / PR body / design doc |
| Essential vs accidental | Domain complexity dismissed because the code looks like CRUD | Read the domain logic before grading |
| Direction of the system | The patch is locally right and splits the system | Does this change make the system more consistent or more split |
| Default posture | Production retries demanded of a local tool — or slacking read as rigor | Read the project's quality bar first |
| Exactly once | GSO use-after-send; three drop branches missing the pool return, buffers lost forever | Enumerate every produce, consume, and discard site including error and close paths; after ownership moves, don't touch |
| The other tree | The panic rooted in the `quic-go` fork's `sendPacketsWithGSO`; the first search only covered the outbound layer | Read the `replace` declarations; grep the fork; a fork finding cites fork source |
| Self-grading | The rationale written by the same model that wrote the experience; the trust plane self-declared; the hit rate self-reported | Ask who judges "met", and whether that judge is the judged; require a cross-family attack or a replayable evidence channel |

## Heuristics

- **Config-axis diff (7 axes).** Before trusting green tests, diff the fixture against production defaults on: (1) limits/MTU, (2) stack/implementation choice, (3) feature flags, (4) timeouts, (5) buffer sizes, (6) routing/network mode, and (7) dependency versions. Uncovered production-default axes are blind spots until declared out of scope.
- **Symmetric bar for inaction and `"matches X"`.** Defending "do nothing", "unreachable in practice", or "matches Linux/upstream" requires the exact same cited `file:line`, constant, or spec evidence as claiming a bug. An uncited `"matches X"` is `unknown`.
- **Discriminating facts only.** True facts shared by both working and failing paths prove nothing — they are the most dangerous form of fake progress. Ask: what observation differs if this claim is true versus false?
- **Regression test and real-constraint stubs.** A regression test earns its keep by failing on the unfixed code along the exact broken axis while control cases stay green, asserting the external invariant or wire/call payload rather than internals. Mocks and stubs must mirror real refusal, deadline, cancellation, and permission semantics (both allow and deny cases); always-succeeding mocks hide production bugs.
- **AI bulk-test bloat.** Watch for PRs that dump dozens of redundant or exploratory test files (`*_fix`, `*_bug`, `*_regression`, `*_simulation`, >400-line padded files, duplicate coverage, or real-network unit tests). Keep concise, deterministic contract tests and shared helpers; flag bloat under `Tests`.
- **Side-effect scope before mutation.** For deletes, unbans, purges, or external write calls, verify the code confirms local target existence and exact scope before invoking the side effect, guaranteeing zero external calls on a missing target.
- **Reversible diff for mechanical refactors.** When a rename or path migration claims "behavior unchanged" and admits a deterministic inverse transform, normalize old vs new and diff line-by-line — it catches string, doc, and config drift that compilers and unit tests miss.
- **Causal inversion and self-serving benchmarks.** A "limit" repeatedly bumped or rationalized after overruns is often a derived value hardcoded as an input constant. For PRs citing benchmarks or reports, separate measurement data from attribution claims — never accept "swapping library X fixes throughput" without measuring whether X is actually the bottleneck.
- **Lazy-handshake deadlock.** All four must hold: the request is delayed to the write path; the read path doesn't drive the request; the relay polls the write direction only when the client already has data; there is no idle timeout. Server-first protocols where this bites: SMTP, FTP, IMAP, POP3 banners. SSH and RDP are client-first (version string, X.224) — don't cite them as server-first.
- **Port of a reference.** Check the protocol's own implementation, not just the repository being copied. A faithful port can port the reference's bug.
- **Sandbox and container args.** Measure with an actual `stat`, not from parameter order: `--perms` can affect only the next operation; `--dir` can be a no-op on an existing path; under a single-uid namespace 0755 vs 0700 can make no readability difference.
- **Structural code smells (judgement heuristics only).** Useful vocabulary when reviewing maintainability or running the separate discovery pass: *Feature Envy*, *Data Clumps*, *Primitive Obsession*, *Repeated Switches*, *Shotgun Surgery*, *Divergent Change*, *Speculative Generality*, *Message Chains*, *Middle Man*, *Refused Bequest*, *Mysterious Name*, *Duplicated Code*. Documented repo standards always override; skip anything tooling enforces; report only the concrete defect and impact — never prescribe a fix or file a finding on a smell name alone.
- **One empty search is not absence.** A search tool returned empty for a path it can't see; the reviewer concluded the file didn't exist, created a duplicate, and invented a dangling-references crisis. Re-verify a load-bearing "it's not there" by another path or tool.
