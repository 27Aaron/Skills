---
name: grilling
description: Grill the user relentlessly about a plan, decision, or idea using frontier-round design-tree interviews. Use when the user wants to stress-test their thinking, uses any 'grill' trigger phrases, or another skill loads grilling. Not for updating GLOSSARY.md/ADRs (pair with domain-modeling or use grill-with-docs) or writing specs (to-spec).
metadata:
  author: Aaron
  version: "2.0.0"
---

# Grilling

Interview the user relentlessly until you reach a shared understanding. Map the subject as a **design tree**: every decision branches into the decisions that hang off it.

## Work the design tree in rounds

The **frontier** is every decision whose prerequisites are already settled — the questions you can ask *now* without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question, give your recommended answer, then stop and wait for the user's answers before the next round.

Format a round like so:

```text
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so a plain **"yes"** agrees with your `➡️` recommended answer — never phrase a question in one direction while recommending the opposite. (For multi-choice questions, state the recommended option clearly on the `➡️` line so "yes" or "1 yes" unambiguously selects it.)

Each round of answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a *later* round, not this one.

## Facts vs decisions

Finding *facts* is your job, never the user's. When a frontier question needs a fact from the environment (codebase, filesystem, git history, docs, tools), dispatch a sub-agent with a fresh context window to find it before asking that round — don't ask the user for anything you could look up yourself, and don't ask speculative partial rounds while exploration is still running. (Only if the host runtime lacks a sub-agent tool, run a focused read-only lookup directly before asking.)

The *decisions* are the user's: put every genuine choice to them and wait. Never silently answer a decision on the user's behalf.

## Ungrillable questions

Some questions cannot be settled by talking — how a UI should feel, whether a layout works, or whether a state model holds up in practice. When the user says "I don't know" or a branch keeps looping on taste or feel, stop grilling that branch and offer to build a throwaway `prototype` to react to, then resume with the answer.

## Exit gate and handoff

The session is done only when the frontier is empty: every branch of the design tree visited, every needed fact looked up (never parked in an "unverified" list), and nothing left silently assumed.

Before asking to confirm shared understanding, present a concise **Settled Decisions** recap preserving exact constraints — ordering guarantees, edge-case rules, negative requirements ("must not"), and numeric defaults — so nothing gets softened or lost if handed off next.

Do **not** implement, edit production code, or act on the plan until the user explicitly confirms shared understanding. Once confirmed, ask how they want to proceed (for software work, e.g. turn it into a spec with `to-spec`, break into tickets with `to-tickets`, or proceed directly to implementation).
