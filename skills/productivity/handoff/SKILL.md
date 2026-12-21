---
name: handoff
description: Compact the current conversation into a portable handoff document for a fresh agent session to pick up cold.
argument-hint: "[focus for the next session, or optional output path]"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# Handoff

Write a concise, portable handoff document summarising the current conversation so a fresh agent can pick up the work cold without re-explaining the setup.

## Where to save

- Save by default to the user's OS temporary directory (`$TMPDIR`, else `/tmp`; `%TEMP%` on Windows) as `handoff-<topic>-<YYYYMMDD-HHMM>.md` — never clutter the current workspace unless the user explicitly provides another output path (e.g., when switching harnesses or resuming after a reboot where temp may be cleared).
- On Unix, restrict permissions on the handoff file (`chmod 600`) when writing under shared `/tmp`.

## What to write

If the user passed arguments, treat them as the focus for the next session and tailor the whole document to serve that next step.

Include these sections (keep each tight — a small fraction of the conversation):

1. **Snapshot & staleness notice** — start with the exact date and time written, the repo/directory, current git branch/HEAD commit, and whether the working tree has uncommitted edits (if applicable). Explicitly tell the next agent that every claim was true at that timestamp and may have moved on: verify live state (branches, working tree, PRs, issues) before acting.
2. **Goal & next-session focus** — what we are trying to achieve and what the next session specifically owns.
3. **Key decisions, reasoning & dead ends** — capture *why* decisions were made, exact constraints to preserve, and approaches already tried and ruled out so the next agent does not repeat failed paths.
4. **Verified vs unverified** — separate verified facts (with command/evidence) from assumptions or open questions. Never present an unverified assumption ("X isn't built", "Y is done") as a settled fact.
5. **Artifacts & pointers** — reference specs, plans, ADRs, issues, PRs, commits, and diffs by **path or URL only**; never copy their contents into the handoff. Flag any referenced artifact that also lives in a temporary directory.
6. **Immediate next steps** — ordered, concrete actions the next agent can execute immediately.
7. **Suggested skills** — name only the genuinely relevant skills for the next session: list model-invocable skills the next agent can call via the Skill tool (e.g., `codebase-design`, `domain-modeling`, `prototype`, `postgres-engineering`, `rest-api-design`), and note any user-invoked workflows (`disable-model-invocation: true`, e.g., `/tdd`, `/review`, `/diagnose`, `/to-spec`, `/to-tickets`) for the user to trigger.

## Redaction

Redact any sensitive information before writing: API keys, auth tokens, cookies, passwords, private keys, credentialed URLs, and personally identifiable information. Replace them with `[REDACTED]` rather than partial prefixes.

## Output to the user

After writing the file, always print:

- The **absolute file path** of the handoff document, and
- A short copy-pasteable starter line (e.g., `Read <absolute-path> and continue.`) so the user can hand it to the next session by path rather than pasting raw markdown into a shell command.
