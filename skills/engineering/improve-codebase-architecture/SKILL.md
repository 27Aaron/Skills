---
name: improve-codebase-architecture
description: Scan a codebase for shallow-module deepening opportunities, render a visual HTML report, and grill through the chosen option to design a deeper interface. Use when explicitly auditing or refactoring module architecture. Not for PR/diff review (review), bug diagnosis (diagnose), or direct code edits without grilling first.
argument-hint: "[module, subsystem, or pain point]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# Improve Codebase Architecture

Surface architectural friction and propose **deepening opportunities**: refactors that turn shallow modules into deep ones. The aim is testability, leverage for callers, locality for maintainers, and AI-navigability.

This workflow is _informed_ by the project's domain model and built on a shared design vocabulary:

- Load the `codebase-design` skill (via your Skill tool, or by reading `codebase-design/SKILL.md` and `codebase-design/DEEPENING.md`) for the architecture vocabulary (**module**, **interface**, **implementation**, **depth**, **deep**, **shallow**, **seam**, **adapter**, **leverage**, **locality**), dependency categories (`in-process`, `local-substitutable`, `ports & adapters`, `mock`), and principles (the deletion test, "the interface is the test surface", "one adapter = hypothetical seam, two = real"). Use these terms exactly in every suggestion, and don't drift into "component," "service," "API," or "boundary."
- The domain language in `GLOSSARY.md` (or contexts listed in `GLOSSARY-MAP.md`) gives names to good seams; ADRs in `docs/adr/` (or the repo's existing ADR directory) record decisions this workflow should not re-litigate.

## Process

### 1. Explore

**Scope before you scan: YAGNI.** Deepening a module pays off by making future changes easier, so put extra weight on parts of the codebase that change frequently. Decide *where* to look before you look:

- If the user named a direction (a module, subsystem, or pain point), take it and skip hot-spot inference.
- Otherwise, inspect recent file churn (`git log --name-only --pretty=format: -n 100` to see which files and directories recur most often) and let those hot spots pull your attention first. If this is not a git repo, is a shallow clone, or churn is scattered with no clear hot spot, widen the net from entry points and core modules.

Read `GLOSSARY-MAP.md` / `GLOSSARY.md` and any ADRs in the target area first.

Then spawn a sub-agent with a fresh context window to walk the scoped area (if the host environment cannot spawn sub-agents, run a scoped read-only pass directly). Pass the sub-agent the target scope/hot spots, domain glossary and ADR summary, and the `codebase-design` vocabulary and principles. Explore organically and note real friction backed by `file:line` evidence:

- Where does understanding one concept require bouncing between many small modules?
- Where are modules **shallow**, with an interface nearly as complex as the implementation?
- Where have pure functions been extracted just for testability, while real bugs hide in how they're called (no **locality**)?
- Where do tightly-coupled modules leak across their seams?
- Which parts of the codebase are untested, or hard to test through their current interface?

**Verify in source before proposing:** read the actual implementations, callers, and tests — never infer shallowness from file or folder names alone. Confirm whether a seam already has two real adapters before calling it hypothetical.

**Apply the deletion test:** imagine deleting a suspected shallow module (absorbing it into its caller or a deeper module). If pass-through complexity vanishes and related logic concentrates in one place, it's shallow. If complexity reappears duplicated across N callers, it's earning its keep.

**Guard against over-deepening (god modules):** do **not** propose merging modules that change for independent reasons, cross a trust/security/runtime boundary, or already justify a real seam with two or more adapters. Deepening concentrates *related* complexity; it never creates a god module.

Aim for **3–5 concrete, evidence-backed candidates** (classified by dependency category from `codebase-design/DEEPENING.md`). If the scoped area is already deep and well-seamed, say so honestly instead of inventing speculative refactors.

### 2. Present candidates as an HTML report

Write a self-contained HTML file to the OS temp directory so nothing lands in the repo. Resolve the temp dir from `$TMPDIR`, falling back to `/tmp` (or `%TEMP%` on Windows), and write to `<tmpdir>/architecture-review-<repo>-<timestamp>.html` so each run gets a fresh, distinguishable file.

Attempt to open it in the user's local browser (`open <path>` on macOS, `xdg-open <path>` on Linux, `start <path>` on Windows); ignore open errors in SSH/WSL/headless environments. Always print the **absolute file path** plus a compact **terminal summary table** (candidate number, title, strength badge, dependency category, and Top recommendation) so the user can review and choose immediately.

The report uses **Tailwind via CDN** (with lightweight fallback CSS for offline viewing) and **Mermaid via CDN** (`securityLevel: "strict"`). Mix Mermaid with hand-crafted CSS/SVG visuals: use Mermaid when relationships are graph-shaped (call graphs, dependencies, sequences), and hand-built divs/SVG when you want something more editorial (mass diagrams, cross-sections, collapse visuals). Each candidate gets a **before/after visualisation**.

For each candidate, render a card (`<article id="candidate-N">`) with:

- **Title**: short, names the deepening
- **Badges**: recommendation strength (`Strong`, `Worth exploring`, `Speculative`) and dependency category (`in-process`, `local-substitutable`, `ports & adapters`, `mock`)
- **Files**: concrete paths / symbols verified in source
- **Before / After diagram**: side-by-side, illustrating the shallowness and the deepening
- **Problem**: one sentence on why the current structure causes friction
- **Solution**: one sentence describing what changes
- **Wins**: short bullets naming gains in locality, leverage, and testability
- **ADR callout** (only if applicable): surface an ADR conflict only when friction is real enough to warrant revisiting it (e.g., _"contradicts ADR-0007, but worth reopening because…"_). Don't list every theoretical refactor an ADR forbids.

End the report with a **Top recommendation** section linking to the winning card's anchor (`#candidate-N`), or an honest summary if no strong deepening candidate was found in scope.

**Use `GLOSSARY.md` vocabulary for the domain, and `codebase-design` vocabulary for the architecture.** If `GLOSSARY.md` defines "Order," talk about "the Order intake module," not "the FooBarHandler," and not "the Order service." (Before diagrams may show raw existing class/file names so the collapse into the domain module is obvious.)

See [HTML-REPORT.md](HTML-REPORT.md) for the full HTML scaffold, escaping rules, diagram patterns, and styling guidance.

Do **not** propose interfaces or edit production code yet. After presenting the report and summary table, ask the user: "Which of these would you like to explore?"

### 3. Grilling loop

Once the user picks a candidate, load the `grilling` and `domain-modeling` skills (via your Skill tool, or by reading `grilling/SKILL.md` and `domain-modeling/SKILL.md`). Walk the decision tree with them in frontier rounds (look up codebase facts yourself; put design decisions to the user): constraints, dependencies, the shape of the deepened module, what sits behind the seam, and which tests move to the new interface vs get deleted.

Side effects happen inline as decisions crystallize:

- **Naming or sharpening a domain concept?** If `GLOSSARY.md` / `GLOSSARY-MAP.md` already exists, update it inline per `domain-modeling/GLOSSARY-FORMAT.md`. If the repo has no glossary yet, confirm with the user before creating a new `GLOSSARY.md`.
- **User rejects the candidate with a load-bearing reason?** Offer an ADR (following `domain-modeling/ADR-FORMAT.md` — hard to reverse, surprising without context, real trade-off), framed as: _"Want me to record this as an ADR so future architecture reviews don't re-suggest it?"_ Place it in the repo's existing ADR directory (`docs/adr/` if none exists). Skip ephemeral or self-evident reasons.
- **Want to explore alternative interfaces for the deepened module?** Load `codebase-design/DESIGN-IT-TWICE.md` and run its parallel sub-agent pattern (or present 3 genuinely distinct designs sequentially if sub-agents aren't available).

**Exit criterion and handoff:** do **not** edit production code during the grilling loop. Once the decision-tree frontier is empty and the user confirms shared understanding, summarize the settled design:

1. Deepened **module** name, location, and responsibility
2. Proposed **interface** (entry points, invariants, error modes)
3. **Seam** and **adapter** strategy (matching its dependency category)
4. **Testing plan** (new interface tests to add; shallow tests to delete)
5. **Migration order** (incremental steps or expand-contract sequence)

Then ask the user how they want to proceed: implement now (e.g., with `tdd`), turn it into a spec (`to-spec`), or slice it into tickets (`to-tickets`).
