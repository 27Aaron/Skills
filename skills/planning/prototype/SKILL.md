---
name: prototype
description: Build a throwaway prototype to settle one unresolved design question — sanity-check whether a state model/logic feels right, or explore radically different UI layouts. Use when talking won't resolve how something should behave or look. Not for implementing settled designs/tickets (tdd), debugging existing bugs (diagnose), or building whole-app demos.
argument-hint: "[design question, state model, or UI screen]"
metadata:
  author: Aaron
  version: "2.0.0"
---

# Prototype

A prototype is **throwaway code that answers one concrete design question** in a single sitting. The question decides the shape — if the design is already clear from talking, skip prototyping and build it for real.

## Pick a branch

Identify which question is being answered using the user's prompt, surrounding code, or by asking if the user is around, then **read the chosen branch file before writing any code**:

- **"Does this logic / state model feel right?"** → read [LOGIC.md](LOGIC.md).
- **"What should this look like?"** → read [UI.md](UI.md).

The two branches produce very different artifacts, so getting this wrong wastes the whole prototype. If the question is genuinely ambiguous and the user isn't reachable, default to whichever branch better matches the surrounding code (a backend module → logic; a page or component → UI) and state the assumption at the top of the prototype.

## Rules that apply to both

1. **Throwaway from day one, and clearly marked as such.** Locate the prototype close to where it will actually be used (next to the module or page it's prototyping for) so context is obvious, and name it so any reader sees it's a prototype, not production. For throwaway UI routes, follow the project's existing routing convention; don't invent a new top-level structure.
2. **Trivial to run.** A UI prototype starts from one command in the project's task runner (`pnpm <name>`, `python <path>`, `bun <path>`, etc.). A logic demo is a single HTML file the user double-clicks. Either way, no setup friction.
3. **No persistence by default.** State lives in memory. Persistence is the thing the prototype is _checking_, not something it should depend on. If the question explicitly involves a database, hit a scratch DB or a local file with a clear `PROTOTYPE` name.
4. **Skip the polish.** No tests, no error handling beyond what makes the prototype _runnable_, no speculative abstractions, no whole-app scope. The point is to learn one thing fast.
5. **Make changes visible.** Logic prototypes render the full relevant state (and whether the last action was accepted or rejected) after every click; UI prototypes surface the active variant label/URL and realistic data states without cluttering the layout under review.
6. **Capture the verdict and keep `main` clean.** Never merge throwaway prototype code into `main`. Once the question is answered:
   - Fold only the validated decision (or properly hardened pure logic module) into the real code, and record the verdict + question settled (in the issue, spec, ADR, or commit message).
   - Archive the prototype itself as a **primary source** on a dedicated `prototype/<name>` branch out of `main` (check `git status` first and ask before switching branches or committing if unrelated work is dirty; if there is no git repo, keep the standalone file outside production source) and leave a pointer to that branch in the issue or spec.
