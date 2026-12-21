---
name: review
description: Review a diff or pull request — check out the revision, run the repo's own checks, and report only findings whose mechanism, contract, and impact are all confirmed. Use when asked to review code, a PR, or a diff. Not for writing the PR text (pull-request), commit messages (git-commit), bug diagnosis (diagnose), or applying the fixes.
argument-hint: "[PR number, URL, or base ref like main / HEAD~5]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.1.0"
---

# Review

Review the change. Don't edit the code, don't merge, and don't commit a write-up unless asked. "Review this" is not permission to comment, approve, or push. The published review states the technical problem only — not how you reviewed it.

Formatting and publishing rules are mechanical — follow them literally. Lenses and blind spots are search directions, not checklists — reason from the code. Domain skills (such as `postgres-engineering` or `rest-api-design`) may supply contract and domain lenses during a review, while this skill governs evidence gating, defect-only reporting, and publishing.

## References

| Need | File |
| --- | --- |
| Verdict lines, body templates, line-comment shape, saved document, user briefing | [comment-format.md](references/comment-format.md) |
| Freeze block, discovery and claim handoffs, evidence tiers, settling rules | [settlement.md](references/settlement.md) |
| Blind-spot map with cases, verification & test heuristics | [blind-spots.md](references/blind-spots.md) |

## Target

- A number reviews that PR. A URL yields owner, repo, and number. Neither, and the repo has a GitHub remote: list open PRs and ask which one.
- Local branch or WIP change ("review since `<ref>`", branch, tag, SHA, `main`, `HEAD~5`): verify `git rev-parse <ref>` resolves and the change set is non-empty first. The change set is `git diff --merge-base <ref>`, untracked files (`git ls-files --others --exclude-standard`), and commits (`git log <ref>..HEAD --oneline`). Skip the GitHub steps.
- Reviewing needs git. Publishing needs `gh` authenticated, or a GitHub write tool. If they asked to publish and neither works, say so and still deliver the review.

For a PR, read `gh pr view <N> --json number,title,author,baseRefName,headRefName,additions,deletions,changedFiles,body,labels`, the file list, and the diff. Don't write that draft into the repo unless asked.

**Spec and standards sources:** locate the originating spec in order — (1) issue references in commit messages or PR body (`#123`, `Closes #45`, `!67`), (2) a spec path passed by the user, (3) a matching file under `docs/`, `specs/`, or `.scratch/`. If none exists, note "no spec available" rather than inventing requirements. For coding standards, check documented repo rules (`CODING_STANDARDS.md`, `CONTRIBUTING.md`, `AGENTS.md`, linter configs) alongside the target file's own baseline.

## Revision

Don't touch the user's worktree or an existing worktree.

1. `git fetch origin pull/<N>/head:refs/review/<N>`, then `git worktree add` a temp directory at that ref. A WSL repo uses WSL git; don't run Windows git on a UNC path.
2. Read the full function bodies there, plus any callee a claim depends on. A call or a signature is not the implementation. For style, read the rest of the target file first and take its naming, errors, tests, and module shape as the baseline.
3. If checkout fails, review the diff and say the check didn't run and what you didn't see.
4. When finished, remove only the worktree this review created, and only if it is clean.

**Freeze what you review.** Record the worktree's absolute path and the revision — the commit SHA, or a hash of the diff when there is no commit. A final review binds to that revision: an edit to the artifact invalidates even an old review or gate, so re-judge against the new revision instead of arguing from the old one. A design observation that could change the direction of the implementation belongs before the code settles, and doesn't edit the artifact either.

You and every second look you spawn share one review epoch. Meanwhile you may do unrelated work, and an observer may keep pulling evidence and write a temporary reproducer outside the artifact. Reopen only for a new valid rebuttal, a new risk dimension, or a change to the artifact. Stop when the current revision has no blocking finding, the relevant gates are green, and the observation tree has produced no new rebuttal. When the freeze must be declared mechanically, put it in the handoff — [settlement.md](references/settlement.md).

On a large diff, enter by semantic boundary and name what you didn't cover. A partial read is not a full review. A necessary cross-package edit, or a CI change, is not automatically out of scope.

Build the known list only after discovery, just before publishing. During discovery, don't read prior reviews, the PR body's conclusions, or governance docs as a list of what to find or skip. The known list is prior review comments, issue comments, the PR body, linked issues, and governance docs the PR or the module cites (AGENTS, ADR, remediation, QA sign-off), each with source, status, and why it matches.

## Checks

Run the repo's own check before calling behavior verified. Read the current CI workflow first: it is the source for tags, features, targets, generated-file checks, and environment. No CI, or it can't be read: take commands from the manifest and repo scripts. Don't invent a command for the stack. A default command is only a candidate when the project defines none, and it must not override CI's flags.

Fold the locally reproducible checks into one run. Don't quietly drop a step that needs a container, a privilege, a service, or another OS — mark `not-run: <step + why>`. Record the command, the exit code, the failure summary, and the CI steps you didn't run. A green subset is not "CI passed". Tests and types beat a model judging its own claim.

**Green only proves the fixture's configuration.** Compare test fixtures against production defaults across concrete axes — limits/MTU, stack/implementation choice, feature flags, timeouts, buffer sizes, routing/network mode, and dependency versions. Any uncovered production-default axis is an explicit gap, not verified.

A suspicious behavior or bug fix gets a minimal test that fails on the broken code along the broken axis (while control cases stay green), asserting the external invariant or emitted wire/call output rather than internals; mocks and stubs must encode real refusal/cancellation/permission constraints (both allow and deny paths), not always succeed. A performance finding carries a measured cost under a comparable load; an estimate, a hunch, or a plan shape is not the number. For a mechanical rename or path migration that claims behavior is unchanged, normalize via the inverse transform and diff line-by-line to catch string, doc, or config drift tests miss.

## Lenses

Search lenses, not a scorecard. Don't produce a finding per row. Comment placement:

| Lens | Look for | Where |
| --- | --- | --- |
| Security | Secrets, injection, missing auth, SSRF, moved privilege boundary, unbounded blocklists where structural closure is needed | Line |
| Correctness | Wrong result, boundaries, null, races, error propagation, resource lifetime, unvalidated side-effect target/scope | Line |
| Performance | N+1, I/O in a loop, needless copies, leaks, lock scope — only with a real cost | Line |
| Maintainability | Complexity, duplication that changes together, derived limits hardcoded as constants, break with the file's baseline | File |
| Tests | Behavior with nothing that can fail, always-succeeding stubs, uncovered prod-default axes, or AI bulk-test bloat (duplicate/padded/exploratory files) | File |
| Architecture | Module boundary, dependency direction, consistency with documented decisions, whether the system gets more consistent or more split | PR |
| Docs | Public API, changelog, README, or an ADR only when this change needs one | PR |

A framework is a tool, not the goal. It can remove accidental complexity; it cannot remove complexity that belongs to the problem. Read the domain before deciding a change is "just CRUD". Then ask: is the framework's premise (scale, churn, team, domain) met here, and does what it removes beat what it adds?

Follow the module's existing structure, or leave a trace: an ADR, a code comment, the PR body, or a linked design doc — any one. No trace is minor. No trace plus demonstrable harm is major. "Low inherent complexity" or "wrong scale" with no evidence stays minor or a question. Attach the structure at `file:line` and what the trace search found.

When an originating spec exists, check three things and quote the spec line for each: (a) missing or partial requirements, (b) unrequested behavior (`scope_drift`), and (c) implemented behavior that deviates from what the spec states.

Style disagreements (names, patterns) are minor or nit unless they break a documented project convention. Don't grade style from a generic best practice, and skip anything automated linters, formatters, or typecheckers already enforce. Documented repo standards always override generic smell heuristics.

A local tool, prototype, or personal script does not owe production retries, idempotency, or fault tolerance. Read the project's own quality bar before calling missing defense a defect. Don't treat extra defense as rigor either.

A port claiming to match another implementation must also be checked against the official protocol or spec — a faithful port can port the reference's bug. When a PR edits a canonical doc, schema, or config that has a rendered copy or runtime snapshot, verify which copy is actually consumed. When a semantic fix merely wraps or mirrors the buggy expression, check whether the original order of operations is itself part of the bug — anchor semantic fixes on the spec, reference implementation, or wire measurement, not the broken code.

## Evidence

Before a severity, when the claim depends on a library, framework, parser, protocol, or language rule — or on whether a real behavior breaks a contract:

1. Look it up. Version-matched official docs or spec, then the contract in source (`file:line`: migrations, types, not the surface of the diff), then behavior an existing test already locks. For peer-visible or wire-boundary numbers (MTU, MSS, headers, framing), the external spec or reference implementation is authority — a self-consistent local comment is a hypothesis, not a spec.
2. Cite the URL and the sentence, or `file:line`.
3. Unconfirmed: not blocking or major. No counterevidence yet: a question for the author. Counterevidence: withdraw it.
4. One empty search is not proof of absence. Search again by another path or tool.

**Symmetric bar and discrimination:** defending inaction ("unreachable in practice", "matches Linux/upstream") requires the same cited `file:line` or spec evidence as claiming a bug — an uncited `"matches X"` is `unknown`. Facts shared by both failing and working paths are non-discriminating and prove nothing. In PRs citing benchmarks or reports, separate measurement data from self-serving attribution claims.

Keep three layers apart. A run proves only the first.

| Layer | Question | Status |
| --- | --- | --- |
| Mechanism | What does the code actually do? | confirmed / disputed / unknown |
| Contract | Which promise, threat model, or design intent does that break? | confirmed / disputed / unknown |
| Impact | Who hits it, and what breaks? | confirmed / disputed / unknown |

No separate design doc does not mean no contract. Contract evidence includes docs, the public API, types, schema, comments, tests, stable caller behavior, and a checkable security invariant.

Blocking or major needs all three confirmed, plus a re-computable source (test, compiler, `file:line`, official doc, or a run). Agreement among same-family readers is not independence and is not that source. Impact alone is not enough. Unknown contract, or an intentional / explicit opt-in that an independent read raised from the code or the docs and that you have not resolved: a question, not major. Your own guess that it "might be intentional" only sends you back to read. If only production or an expert can judge the impact, say so and don't keep the rating unless the author confirms it.

Appearance is not semantics. "No timezone suffix" is not "parsed in the server timezone". "The socket connects" is not "this breaks the isolation promise". Checking one property (it terminates) and missing another (it writes) fails the gate.

### Before a major, or any suggestion

Answer, and don't publish the answers:

1. What would the author reply, in one or two technical sentences? Does it violate a named contract, or is it an intentional opt-in?
2. What is the deepest thing you actually read — the callee's body, or the call site?
3. For a suggestion: does it survive this language's dispatch, types, concurrency, and ownership?

No answer, or the answer shows the read was shallow: downgrade to a question, or go read.

### Easy to miss

Directions, not a list to finish. Cases and countermeasures: [blind-spots.md](references/blind-spots.md).

| Direction | What goes wrong |
| --- | --- |
| Depth | You stopped at the call and missed an early return in the body |
| Writes | You proved it doesn't panic and missed a store to shared state |
| Language | "Extract a helper" ignores static dispatch, ownership, or aliasing |
| Confidence | "Verified" or "this correctly fixes X" with no tool output |
| Breadth | You covered the visible surface and not the semantic one |
| Config-axis gap | Fixture passes on safe defaults while production defaults diverge (MTU, flags, timeouts, versions) |
| Self-consistent comment | Local comment encodes buggy behavior as intent; external spec or wire authority went unchecked |
| Unconsumed copy | Canonical doc/schema/config edited while runtime consumes a separate snapshot or generated copy |
| Defect-shaped fix | Semantic fix wraps or mirrors the broken expression instead of anchoring on the spec's operation order |
| Unbounded blocklist | Guard enumerates an infinite failure surface instead of using structural closure |
| Cargo-cult | A best practice whose premise isn't met |
| Undocumented departure | A break with the surrounding design, with no trace, sold as an architecture decision |
| Essential vs accidental | Accidental complexity treated as inherent, or domain complexity dismissed because the code looks like CRUD |
| Direction of the system | The patch is locally fine and splits the system |
| Default posture | Production hardening demanded of a local tool, or the reverse |
| Exactly once | Return, close, or deliver counted on the happy path only |
| The other tree | The bug is in a `replace`, fork, or dependency, not the workspace you grepped |
| Self-grading | The party being judged also declares success |

## A separate pass

Do this only when one of these is true: the user named simplicity, duplication, or a principle (KISS, DRY, SOLID, YAGNI, Law of Demeter); the change adds or removes a cross-module abstraction, helper, or interface, or repeats a guard, mapping, or error path across modules; or the semantic surface is more than you can cover (a huge diff is a signal, not an automatic trigger).

Don't do it for formatting, generated files, or vendored trees. Don't do it for a single-module edit with no cross-module semantic change, or for a naming preference, unless the user named the principle. Record why it did or didn't run. Not running is not a pass or a fail.

One pass, not one pass per principle. Freeze your own candidate list before the observer returns so independent findings stay distinguishable. It sees the worktree, the diff range, the language, and entry symbols — not the draft, prior comments, the known list, transcript files, or your reasoning. If you can't keep that separate, the pass didn't happen; don't backfill it with five ordinary reads. The handoff template is in [settlement.md](references/settlement.md).

Language idiom, the project contract, and the security boundary outrank a cross-language principle. Don't use simplicity to weaken validation, error handling, or real domain complexity. Duplication is not a finding until the copies change for the same reason. A coupling finding needs the premise and a checkable effect. A principle name, a long call chain, or "it looks awkward" is not a finding. Thin evidence is a question, not a padded finding. Re-read every candidate in the source before it becomes a finding. Don't publish the pass itself.

## Settle

The check above covers behavior it actually ran. A second look covers a gap that would change the conclusion. They don't stand in for each other. Headcount is not verification. Wanting to approve does not by itself require another reader. An unfinished check is not waived because an earlier reader already returned.

**Out-of-band landing:** a second reader agreeing inside the transcript is an in-band judge, not verification. Every load-bearing claim must point to a signal outside the transcript (command and exit code, emitted bytes, compiler/test output, world state) captured **after** the artifact's last edit — stale pre-edit checks are partial, not validated. Check for `scope_drift` (edits beyond the stated goal/contract) and `claim_overreach` (verdict stronger than the evidence). Evidence tiers and handoffs: [settlement.md](references/settlement.md).

Pick the gap: implementation and language semantics, or runtime behavior, boundaries, and whether the tests are real. Don't preset two roles or a vote. Never mix `perspective-discovery` and `claim-verification` inputs or outputs in one observer.

Settle within a layer. A rebuttal from the code or the docs is not outvoted. An unknown that affects what this change promises: get the evidence or narrow the claim. Don't ship a major while any layer is disputed or unknown.

Approve only when this revision meets the review's goal and the applicable constraints, with no unresolved blocking or major. Closed old findings, green tests, and a finished agent are each not sufficient. The must-fix items in the body match the verdict line.

If the revision or the contract changes mid-review, re-check only the part that change invalidates. A cross-family read counts only when the request actually went to another family, not because a tool was named that way. If substantive uncertainty remains when you stop, state one line in your user briefing: `"Fails if <X> holds; <Y> was not verified."`

## Severity

| Level | Means |
| --- | --- |
| blocking | Security or correctness broken against a confirmed contract. A person fixes it or explicitly accepts it. Don't drop it because it seems rare, and don't raise it quietly either |
| major | All three layers confirmed, short of must-fix. Performance and architecture land here only with the evidence above |
| minor | Optional. Default for style and for an undocumented design departure |
| nit | Spelling, formatting |

## Report

Report the defect: where, trigger, impact, evidence. No fix, no "should", no corrected snippet. For a security tradeoff, state the fact ("when workspace is `/tmp`, the outer `/tmp` is no longer isolated") and don't choose usability versus isolation.

One language, the one this repo's reviews already use. No mixed sentences. Scan before publishing.

Lead with the result, in this order. The verdict line is never folded:

1. One or two plain sentences: the conclusion and one reason. No severity tags, no lens names. "Mostly names and comments; nothing functional. A few variables don't match their return type." Not "Minor — maintainability: seven names violate snake_case, see the matrix."
2. The verdict: `✅ APPROVE — 0 blocking / 0 major`, `🔴 CHANGES REQUESTED — N blocking / M major`, or `💬 COMMENT — 0 blocking / 0 major`. A comment review does not contain the word approve.
3. The index, in a folded block. Zero findings: omit it.

On a pass, each line is severity, one-line topic, `file:line`, one-line impact, then one line for what you ran. With a blocking or major, the line comment is the only full text; the index is severity, topic, `file:line`, and "see the line comment". A finding with no line anchor, or a PR-level finding, is written in full once, in the body.

Line comments: at most 20, the ones that matter. Several minors in one file become one file-level comment. Blocking and major go on the line (`path`, `line`, `side`).

Exact templates — both index tiers, the inline shape, the saved document, the briefing table: [comment-format.md](references/comment-format.md).

To the user, also give the count by lens, any residual-uncertainty line, and the merge suggestion: approve when both counts are zero; request changes when either is not; comment when only minor or nit remains and they didn't ask to approve. If you posted, give the URL.

## Publish

Don't post unless this message explicitly says to publish, comment, or approve. When it does, post — don't ask for the same decision again. Ask only for a fact you still lack (which PR, approve or comment). "Review this" has no publish in it. Delegation with no publish in it still doesn't post. If they want to read the full text first, show it and wait; the next explicit publish is the authorization.

One review, one transaction:

1. Confirm the GitHub identity, then open a pending review. Don't submit it yet.
2. Add each blocking and major line comment to that pending review.
3. Submit the deduped body. The event matches the text: blocking or major → request changes; zero and they asked to approve → approve; they asked only to comment → comment.
4. A failed line comment stays on that pending review. Don't open a second one. Fix and continue, or delete the pending review if they say to.

Don't `gh pr review --approve` on the side. That creates a second review.

Before posting, diff the draft against the known list — pull it with `gh api --paginate` from `repos/<owner>/<repo>/pulls/<N>/reviews`, `.../pulls/<N>/comments`, and `.../issues/<N>/comments`, plus the PR body, linked issues, and the governance docs. Drop repeats, or say which prior reviews already raised them. A recorded tradeoff is not a new finding without new contract evidence; with it, label the comment a reconsideration and cite the old decision.

A review POST is not idempotent, and a submitted review cannot be cleaned up by retrying — DELETE only works on a pending review, and an outside contributor's PUT 404s. Truncated output is not failure. Exit 0 and no error means it landed. Record each returned id. Before any retry, list reviews and comments and compare ids; don't hit the same endpoint twice hoping. Send the body as UTF-8, through a typed body field or an `--input` file. Don't pass a multiline body with `-F body="$var"`, and don't strip the review's language down to ASCII.

## Save and approve

Save a `docs/reviews/` write-up only when asked. Commit it to the PR head locally; push only when they separately say to push. The publish authorization is not a push authorization. Otherwise create no commit. The document skeleton is in [comment-format.md](references/comment-format.md).

An explicit approve publishes an approval only when there is no unresolved blocking or major, the checks you rely on actually passed, and the evidence covers this revision against its contract. Otherwise refuse, and comment or request changes with the reason. Don't count reviewers.
