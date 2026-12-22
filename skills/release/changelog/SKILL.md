---
name: changelog
description: Write, update, review, or cut releases from a CHANGELOG.md following Keep a Changelog — entry types (Added, Changed, Deprecated, Removed, Fixed, Security), the Unreleased section, ISO dates, and yanked releases. Use whenever the user mentions changelogs, release notes, or documenting what changed in a version. For version numbers, use semver. Not for commit messages or PR descriptions.
metadata:
  author: Aaron
  version: "1.1.0"
---

# Changelog

Follow the repo's existing changelog format first; apply Keep a Changelog only where none exists. A changelog is a curated, human-readable list of notable changes per version — never a dump of the git log.

## Format

Name the file `CHANGELOG.md` (not `HISTORY`, `NEWS`, `RELEASES`).

```markdown
# Changelog

## [Unreleased]

### 🐛 Fixed
- Export ignored the `format` query parameter.

## [1.2.0] - 2026-10-31

### ✨ Added
- CSV export for reports.

### ⚠️ Deprecated
- `exportXml()` — use `export("xml")` instead; removal planned for 2.0.0.

[Unreleased]: https://github.com/user/repo/compare/v1.2.0...HEAD
[1.2.0]: https://github.com/user/repo/releases/tag/v1.2.0
```

- Latest version first; every released version gets an entry.
- Dates as `YYYY-MM-DD` — unambiguous and sortable; never `10/31/2026` or `Oct 31st`.
- Version headings are link references pointing at the tag or compare view, so sections are linkable.
- Skip generic boilerplate ("All notable changes...", "The format is based on Keep a Changelog...") unless the repo already has it or the user asks for it. Only add a short note up top when the versioning scheme is non-obvious (e.g., CalVer).
- Use the section emojis below by default on new changelogs, while preserving an existing repo's established heading style (plain text or its own emoji set). Check release automation (e.g., CI scripts extracting notes from `## [<version>]`) before changing heading syntax.

## Entry types

| Heading | For |
| --- | --- |
| `### ✨ Added` | New features |
| `### 🔄 Changed` | Changes to existing functionality |
| `### ⚠️ Deprecated` | Soon-to-be removed features |
| `### 🗑️ Removed` | Now-removed features (promoted from `Deprecated`) |
| `### 🐛 Fixed` | Bug fixes |
| `### 🛡️ Security` | Vulnerability fixes |

One type per entry. When torn between `Changed` and `Fixed`: unintended behavior corrected is `Fixed`; intended behavior altered is `Changed`.

## Workflow

- **Adding an entry**: record notable changes under `Unreleased` as they land, not at release time. Aim for one crisp, scannable line per bullet (~10–25 words); group related small changes together, omit low-impact tweaks, and skip commit SHAs or merge noise.
- **Consolidating `Unreleased`**: when later work evolves or supersedes an earlier `Unreleased` bullet, merge them into a single current statement instead of keeping intermediate steps.
- **Cutting a release**: turn `## [Unreleased]` into `## [<new version>] - <today>`, start a fresh empty `## [Unreleased]` above it, and add the link reference. Pick the version with the semver skill.
- **Reviewing**: check the anti-patterns below first; then verify every version has an entry, every date parses as ISO, and entries stay concise for users.

## Anti-patterns

- **Commit dumps.** Merge commits, "fix typo", docs-only commits are noise. An entry summarizes the noteworthy difference, often spanning several commits, for humans.
- **Internal implementation trivia.** Drop private type/function names, internal refactors, and minor edge-case tweaks unless users interact with them directly.
- **Wall-of-text bullets.** Avoid 50+ word comma-separated catch-all bullets; summarize the theme cleanly or split genuinely distinct user-facing changes.
- **Boilerplate injection.** Don't prepend Keep a Changelog / SemVer filler paragraphs to a changelog that doesn't have them.
- **Soft-pedaling breakage.** Deprecations, removals, and breaking changes are the most valuable content. If nothing else is recorded, record these — upgrading users must be able to see what will break, remove their usage, then upgrade again.
- **Ambiguous dates.** Regional formats confuse readers; ISO `YYYY-MM-DD` doesn't.
- **Partial updates.** A changelog that misses changes is as dangerous as none — users assume it's the single source of truth. Keep it consistent, or don't keep one.

## Edge cases

- **Yanked releases** stay listed: `## [0.0.5] - 2026-01-13 [YANKED]`. The tag is loud on purpose and bracketed so it parses.
- **GitHub Releases** are not a changelog: non-portable and easy to miss. Keep `CHANGELOG.md` as the source of truth; generate release notes from it.
- **Rewriting is fine** to add a missed release or a forgotten breaking change. Unlike released code, released changelog entries may be corrected.
- No universal standard exists beyond this convention — don't reformat a repo's established changelog wholesale to match it.
