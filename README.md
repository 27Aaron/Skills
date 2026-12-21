<h3 align="center">Skills</h3>

<p align="center">
  <img src="https://raw.githubusercontent.com/27Aaron/27Aaron/main/assets/dividers/laser.svg" width="520" alt="" />
</p>

<p align="center">Reusable <code>SKILL.md</code> workflows for coding agents.</p>

<p align="center">
  <a href="https://agentskills.io">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://img.shields.io/badge/format-SKILL.md-F29A94?style=for-the-badge&logo=markdown&logoColor=7FB8DF&labelColor=1B1B1D" />
      <source media="(prefers-color-scheme: light)" srcset="https://img.shields.io/badge/format-SKILL.md-CE514F?style=for-the-badge&logo=markdown&logoColor=3D7AA3&labelColor=F7F2EE" />
      <img alt="SKILL.md format" src="https://img.shields.io/badge/format-SKILL.md-F29A94?style=for-the-badge&logo=markdown&logoColor=7FB8DF&labelColor=1B1B1D" />
    </picture>
  </a>
  <a href="LICENSE">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://img.shields.io/badge/license-MIT-F29A94?style=for-the-badge&logo=opensourceinitiative&logoColor=C2A2E8&labelColor=1B1B1D" />
      <source media="(prefers-color-scheme: light)" srcset="https://img.shields.io/badge/license-MIT-CE514F?style=for-the-badge&logo=opensourceinitiative&logoColor=7D5EA0&labelColor=F7F2EE" />
      <img alt="MIT License" src="https://img.shields.io/badge/license-MIT-F29A94?style=for-the-badge&logo=opensourceinitiative&logoColor=C2A2E8&labelColor=1B1B1D" />
    </picture>
  </a>
</p>

## Install

```bash
npx skills add 27Aaron/Skills
```

Or clone the repository and symlink individual skill folders into `~/.agents/skills/`.

## Skills

### Engineering

[`skills/engineering/`](skills/engineering/)

| Skill | Description |
| --- | --- |
| [`diagnosing-bugs`](skills/engineering/diagnosing-bugs/) | Reproduce, minimise, hypothesise, instrument, and fix hard bugs or performance regressions |
| [`improve-codebase-architecture`](skills/engineering/improve-codebase-architecture/) | Scan for shallow-module refactors, output an HTML report, and grill through the chosen option |
| [`postgres-engineering`](skills/engineering/postgres-engineering/) | PostgreSQL schemas, SQL, indexes, migrations, RLS, transactions, and query/lock/vacuum diagnosis |
| [`prototype`](skills/engineering/prototype/) | Build throwaway logic or UI prototypes to answer a design question |
| [`rest-api-design`](skills/engineering/rest-api-design/) | REST API contracts: resources, HTTP semantics, errors, pagination, auth, idempotency, rate limits, versioning |
| [`review`](skills/engineering/review/) | Evidence-gated code, diff, and pull request review |
| [`tdd`](skills/engineering/tdd/) | Red-green-refactor test-driven development, test seams, anti-patterns, and mocking |
| [`to-spec`](skills/engineering/to-spec/) | Synthesize the current conversation into a spec on the issue tracker |
| [`to-tickets`](skills/engineering/to-tickets/) | Break a plan or spec into vertical-slice tickets with blocking dependencies |
| [`triage`](skills/engineering/triage/) | Move issues and external PRs through triage roles and write agent-ready briefs |

### Productivity

[`skills/productivity/`](skills/productivity/)

| Skill | Description |
| --- | --- |
| [`grill-me`](skills/productivity/grill-me/) | Frontier-round design-tree interview to sharpen a plan or design |
| [`grill-with-docs`](skills/productivity/grill-with-docs/) | Design-tree interview that updates `GLOSSARY.md` and ADRs inline |
| [`handoff`](skills/productivity/handoff/) | Compact a conversation into a handoff document for the next session |
| [`teach`](skills/productivity/teach/) | Multi-session teaching workspace with missions, resources, glossary, and learning records |
| [`writing-anti-patterns`](skills/productivity/writing-anti-patterns/) | Catch AI-writing anti-patterns and match a writer's voice from samples |

### Release

[`skills/release/`](skills/release/)

| Skill | Description |
| --- | --- |
| [`changelog`](skills/release/changelog/) | Maintain and cut releases in `CHANGELOG.md` following Keep a Changelog |
| [`git-commit`](skills/release/git-commit/) | Write, review, and fix Conventional Commits messages |
| [`pull-request`](skills/release/pull-request/) | Write, review, create, update, and merge GitHub pull requests |
| [`semver`](skills/release/semver/) | Decide version bumps, pre-releases, precedence, and deprecation per SemVer 2.0.0 |

## Attribution & License

Original skills and modifications are licensed under the [MIT License](LICENSE). Adapted upstream skills and referenced material are attributed with pinned commit and license links in [third-party/README.md](third-party/README.md).
