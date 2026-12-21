---
name: to-tickets
description: Break a plan, spec, or conversation into tracer-bullet vertical-slice tickets with blocking edges, published to the issue tracker or local markdown.
argument-hint: "[spec path, #issue, or URL]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# To Tickets

Break a plan, spec, or conversation into a set of **tickets**: tracer-bullet vertical slices, each declaring the tickets that **block** it.

**Where they go:** publish to the repo's issue tracker (GitHub Issues via `gh` by default, or GitLab/Linear if the repo uses one) or as local markdown files under `.scratch/<feature-slug>/issues/`. Confirm the target destination before creating remote issues — and in a git fork, check `gh repo view --json nameWithOwner` first so you never file into an upstream repo by mistake.

## Process

### 1. Gather context

Work from whatever is already in the conversation context. If the user passes a reference (a spec path, an issue number, or a URL) as an argument, fetch it and read its full body and comments.

If the entire change fits cleanly inside a **single fresh context window**, tell the user and recommend skipping ticket slicing (proceed directly to implementation / `tdd`) rather than manufacturing artificial micro-tickets.

### 2. Explore the codebase (optional)

If you have not already explored the codebase, do so to understand the current state of the code. Read `GLOSSARY.md` / `GLOSSARY-MAP.md` and any ADRs in the area (e.g., `docs/adr/` or the repo's existing ADR directory); ticket titles and descriptions should use the project's domain vocabulary and respect relevant ADRs.

Look for opportunities to prefactor the code to make the implementation easier: *"Make the change easy, then make the easy change."*

### 3. Draft vertical slices

Break the work into **tracer bullet** tickets:

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE path through every layer (schema, API, UI, tests): vertical, NOT a horizontal slice of one layer
- A completed slice has a concrete demo or verification path on its own
- Each slice is sized to fit comfortably in a single fresh context window — group tightly coupled micro-changes rather than over-decomposing into tiny 3-line tickets
- Any prefactoring comes first as its own prerequisite slice
- Acceptance criteria must be **falsifiable**: observable, owned solely by this ticket, and false at the base commit before this ticket is implemented

</vertical-slice-rules>

Give each ticket its **blocking edges**: the other tickets that must complete before it can start. Verify the dependency graph is acyclic (no circular blockers) and that at least one ticket has no blockers and can start immediately.

**Wide refactors are the exception to vertical slicing.** A **wide refactor** is one mechanical change (rename a column, retype a shared symbol) whose **blast radius** fans across the whole codebase, so a single edit breaks thousands of call sites at once and no vertical slice can land green. Don't force it into a tracer bullet; sequence it as **expand–contract**. First **expand**: add the new form beside the old so nothing breaks. Then **migrate** call sites in batches sized by blast radius (per package, per directory), each batch its own ticket blocked by the expand, keeping CI green batch to batch because the old form still exists. Finally **contract**: delete the old form once no caller remains, in a ticket blocked by every migrate batch. When even the batches can't stay green alone, keep the sequence but let them share an integration branch that all block a final integrate-and-verify ticket; green is promised only there.

### 4. Quiz the user

Present the proposed breakdown as a numbered list. For each ticket, show:

- **Title**: short descriptive name
- **Blocked by**: which other tickets (if any) must complete first
- **What it delivers & how to demo/verify it**: the end-to-end behaviour this ticket makes work and the concrete check that proves it (a ticket with no demo/verification path is usually a horizontal slice)

Ask the user:

- Does the granularity feel right (too coarse / too fine), and should any tickets be merged or split?
- Are the blocking edges accurate (only genuine prerequisites)?
- Confirm the publish destination (specific repo via `gh repo view` vs `.scratch/<feature-slug>/issues/`).

Iterate until the user approves the breakdown.

### 5. Publish the tickets

Publish the approved tickets in topological / dependency order (**blockers first**) so every ticket can reference real identifiers for its blockers:

- **Local files** → write one file per ticket under `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbered from `01` in dependency order. Each file's **Blocked by** lists the numbers/titles it depends on. Always write one ticket per file — never a single combined file.
- **GitHub Issues (`gh`)** →
  - Check existing labels first (`gh label list`) and apply `ready-for-agent` only if the repo uses that label (or ask before creating it).
  - Link parent and blockers natively whenever supported: `gh issue create --parent <parent> --blocked-by <n>,<n> ...` (`gh` 2.94+). On older `gh`, link via REST after creation using numeric database IDs (`gh api repos/<owner>/<repo>/issues/<n> --jq .id`, *not* `#number` or `node_id`):
    - Sub-issue: `gh api --method POST repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id=<child-db-id>`
    - Blocker: `gh api --method POST repos/<owner>/<repo>/issues/<child>/dependencies/blocked_by -F issue_id=<blocker-db-id>`
  - Only when native sub-issues or native dependencies are unavailable on the tracker, fall back to `Part of #<parent>` / the `## Blocked by` body section.
- **Other real trackers (GitLab, Linear, …)** → publish blockers first, use native parent/sub-issue and blocking links where available, and apply the repo's ready-for-agent label if present.

Do **not** close or modify any parent issue.

After publishing, print the created ticket list (IDs/URLs or file paths) and highlight the **initial frontier** — the tickets with zero open blockers ready to start immediately. (Generated tickets are agent-ready by construction; don't run `triage` over them.)

<local-ticket-template>

# <NN>: <Ticket title>

**What to build:** the end-to-end behaviour this ticket makes work, from the user's or caller's perspective, plus any key invariants/seams from the spec a fresh session must preserve (not a layer-by-layer implementation list).

**Blocked by:** the numbers/titles of the tickets that gate this one, or "None (can start immediately)".

**Status:** ready-for-agent

- [ ] Observable, falsifiable acceptance criterion 1 (false before this ticket, verified on its own)
- [ ] Observable, falsifiable acceptance criterion 2

</local-ticket-template>

<issue-template>

## Parent (optional)

The parent issue's title followed by its reference on the tracker (e.g., `Spec title #42`). Omit when there is no parent issue.

## What to build

The end-to-end behaviour this ticket makes work, from the user's or caller's perspective, plus any key invariants/seams from the spec a fresh session must preserve (not layer-by-layer implementation).

## Acceptance criteria

- [ ] Observable, falsifiable criterion 1 (false before this ticket, verified on its own)
- [ ] Observable, falsifiable criterion 2

## Blocked by

- A reference to each blocking ticket, or "None (can start immediately)". Omit this section when blockers were set as native edges.

</issue-template>

In either form, avoid volatile file paths or code snippets: they go stale fast. **Exception:** if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline the decision-rich core and note briefly that it came from a prototype.
