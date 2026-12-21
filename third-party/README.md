# Third-Party Attribution

English · [简体中文](README.zh-CN.md)

Skills in this repository that adapt upstream skills or incorporate external specifications and reference material. Every source and license link is pinned to the exact commit used.

## Upstream Sources

| Repository | Pinned Commit | License | Copyright |
| --- | --- | --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | [`bbadaa6`](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18) · [`6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb) | [MIT](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/LICENSE) | Copyright (c) 2026 Matt Pocock |
| [olicesx/kixparadigm](https://github.com/olicesx/kixparadigm) | [`aadd058`](https://github.com/olicesx/kixparadigm/tree/aadd058d6360f13ad842e2501d56e4417fddbd26) | [MIT](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/LICENSE) | Copyright (c) 2026 kixparadigm contributors |
| [cursor/plugins](https://github.com/cursor/plugins) (`pstack`) | [`6e5454d`](https://github.com/cursor/plugins/tree/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack) | [MIT](https://github.com/cursor/plugins/blob/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack/LICENSE) | Copyright (c) 2026 Lauren Tan |
| [olivierlacan/keep-a-changelog](https://github.com/olivierlacan/keep-a-changelog) | [`9f482d1`](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/source/en/1.1.0/index.html.haml) (`1.1.0`) | [MIT](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/LICENSE) | Copyright (c) 2014 Olivier Lacan |
| [semver/semver.org](https://github.com/semver/semver.org) | [`839c747`](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md) (`v2.0.0`) | [CC BY 3.0](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md#license) | Declared in spec |
| [tw93/Kami](https://github.com/tw93/Kami) | [`3fc9837`](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/skills/kami/references/anti-patterns.md) | [MIT](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/LICENSE) | Copyright (c) 2026 Tw93 |
| [MidAutumnMoon/TaysiTsuki](https://github.com/MidAutumnMoon/TaysiTsuki) | [`770c0f6`](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/.agents/skills/writing-style/SKILL.md) | [MIT](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/LICENSE) | Copyright (c) 2021 MidAutumnMoon |

## Adapted Skills

### Planning

| Skill | Upstream | Adaptation |
| --- | --- | --- |
| [`grill-me`](../skills/planning/grill-me/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grill-me) | User-invoked wrapper delegating to `grilling`; added `argument-hint` |
| [`grill-with-docs`](../skills/planning/grill-with-docs/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/grill-with-docs) | User-invoked wrapper delegating to `grilling` + `domain-modeling`; moved into `planning/` and added `argument-hint` |
| [`grilling`](../skills/planning/grilling/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling) | Shared frontier-round grilling protocol in `planning/`; added yes/recommendation alignment, sub-agent fallback, `prototype` escape hatch for ungrillable branches, and Settled Decisions recap |
| [`prototype`](../skills/planning/prototype/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/prototype) | Throwaway logic and UI prototypes (`LOGIC.md`, `UI.md`); moved into `planning/`, added `argument-hint`, negative triggers, `file://`-safe HTML & action-log rules, query-param/keyboard-safe UI switcher, and `prototype/<name>` archiving safety |
| [`to-spec`](../skills/planning/to-spec/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-spec) | Conversation-to-spec synthesis in `planning/`; added `argument-hint`, fork/destination & label safety, non-padded stories (plus refactor alternative), exact-constraint retention, and `codebase-design` seam alignment |
| [`to-tickets`](../skills/planning/to-tickets/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-tickets) | Vertical-slice tracer-bullet tickets with blocking edges and expand–contract refactors in `planning/`; added `argument-hint`, single-session skip & demo-path/falsifiable-AC checks, native GitHub sub-issue/blocking commands, and fork/label safety |
| [`triage`](../skills/planning/triage/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/triage) | Five-role issue/PR triage state machine, claim verification, agent briefs, `.out-of-scope/` KB in `planning/`; added `argument-hint`, fork/label/state-swap & close-comment safety, full-comment fetch rule, `diagnose`/`review` boundaries, and consistent brief/KB templates |

### Engineering

| Skill | Upstream | Adaptation |
| --- | --- | --- |
| [`codebase-design`](../skills/engineering/codebase-design/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/codebase-design) | Deep-module vocabulary (`port` added), anti-over-deepening guardrails, dependency categories (`DEEPENING.md`), and read-only / fallback interface exploration (`DESIGN-IT-TWICE.md`) |
| [`diagnose`](../skills/engineering/diagnose/) | [`diagnosing-bugs` @ `bbadaa6`](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/diagnosing-bugs) | Renamed to `diagnose`; added fast-paths, perf/flaky tracks, falsification loop-back, root-cause gate, and multi-line HITL capture |
| [`domain-modeling`](../skills/engineering/domain-modeling/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/domain-modeling) | Active domain modeling, `GLOSSARY-FORMAT.md`, and `ADR-FORMAT.md`; extended with existing-path respect, first-creation confirmation, non-destructive ADR superseding, multi-context split criteria, and anchor-safe headings |
| [`improve-architecture`](../skills/engineering/improve-architecture/) | [`improve-codebase-architecture` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/improve-codebase-architecture) | Renamed to `improve-architecture`; added churn hot-spots, over-deepening guardrail, exit handoff, and Mermaid/escaping fixes |
| [`tdd`](../skills/engineering/tdd/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/tdd)<br>[`cursor/plugins` @ `6e5454d`](https://github.com/cursor/plugins/blob/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack/skills/tdd/SKILL.md) | Merged vertical-slice TDD & `mock drift` (`tests.md`, `mocking.md`) with bug-fix pragmatism, impractical-test fallback, guardrails, and `codebase-design` dependency categories |

#### [`engineering/review`](../skills/engineering/review/) Source Breakdown

Primarily distilled from `olicesx/kixparadigm@aadd058`, supplemented with local-diff and spec-alignment rules from `mattpocock/skills@6634aff`:

| Upstream File | Contributed to `review` |
| --- | --- |
| [`kixpower-review.prompt.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/prompts/kixpower-review.prompt.md) | PR review workflow, evidence gate, review epoch, GitHub publish transaction, comment format |
| [`SKILL.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/skills/kixparadigm/SKILL.md) (`kixparadigm`) | Three-channel independence, blind-spot framing, freeze block |
| [`kixpower-reviewer.agent.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/agents/kixpower-reviewer.agent.md) | Read-only observer isolation, `claim-verification` vs `perspective-discovery` mode split |
| [`kix-review-patterns.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset-classic/memories/kix-review-patterns.md) | Reference-port check and lazy-handshake deadlock heuristic |
| [`verification-lessons.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/memories/verification-lessons.md) | 7-axis config diff, comments-as-hypotheses, unconsumed copy, defect-shaped fix, unbounded blocklist, out-of-band landing |
| [`ai-agent-practices.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/memories/ai-agent-practices.md) | Real-constraint stubs, side-effect scope, reversible refactor diff, causal inversion & benchmark split |
| [`ai-test-pruning.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/memories/ai-test-pruning.md) | AI bulk-test bloat signals under the `Tests` lens |
| [`kix_settlement.v1.json`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/laya-guard/questions/kix_settlement.v1.json) | Four evidential support tiers, `scope_drift` and `claim_overreach` checks |
| [`code-review/SKILL.md`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/code-review/SKILL.md) (`mattpocock`) | Fixed-point local/WIP diff with untracked files, spec/standards discovery, 3-way spec alignment, tooling-enforced skip rule, Fowler smell vocabulary |

### Productivity

| Skill | Upstream | Adaptation |
| --- | --- | --- |
| [`handoff`](../skills/productivity/handoff/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/handoff) | Session handoff rules: dated snapshot & staleness notice, structured sections (why/dead-ends, verified vs unverified, artifact pointers, suggested skills), `0600` temp-file naming/path override, `[REDACTED]` rules, and copy-pasteable starter prompt |
| [`teach`](../skills/productivity/teach/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/teach) | Multi-session teaching workspace (`MISSION`, `RESOURCES`, `LEARNING-RECORD` formats); synced opened-URL citations & orphan glossary removal, added workspace safety check, session rhythm/baseline calibration, `file://`-safe relative asset links, and render-time shuffled `./assets/quiz.js` |

## Referenced Specifications & Guides

Original skills in this repository that incorporate rules, tables, or sections from external specs and guides:

| Skill | Source | Incorporated |
| --- | --- | --- |
| [`release/changelog`](../skills/release/changelog/) | [keep-a-changelog `1.1.0`](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/source/en/1.1.0/index.html.haml) | Format template, entry types, Unreleased workflow, anti-patterns, yanked releases |
| [`release/semver`](../skills/release/semver/) | [SemVer `v2.0.0`](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md) | Bump rules, `0.y.z` / `1.0.0` guidance, precedence, deprecation policy, validation regex |
| [`productivity/writing-anti-patterns`](../skills/productivity/writing-anti-patterns/) | [Kami `anti-patterns.md`](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/skills/kami/references/anti-patterns.md)<br>[TaysiTsuki `writing-style`](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/.agents/skills/writing-style/SKILL.md) | Anti-pattern tables (content, metrics, structure, sources, tone, charts)<br>"Rhythm and Restraint" and "Matching a Voice" |
