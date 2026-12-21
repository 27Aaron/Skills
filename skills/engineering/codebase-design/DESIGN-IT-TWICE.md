# Design It Twice

When the user wants to explore alternative interfaces for a chosen deepening candidate, use this parallel sub-agent pattern. Based on "Design It Twice" (Ousterhout): your first idea is unlikely to be the best.

Uses the vocabulary in [SKILL.md](SKILL.md): **module**, **interface**, **port**, **seam**, **adapter**, **leverage**, **locality**.

## Process

### 1. Frame the problem space

Before spawning sub-agents, write a user-facing explanation of the problem space for the chosen candidate:

- The constraints any new interface must satisfy (including invariants, ordering, error modes, and what must remain unchanged)
- The dependencies it relies on, and which category they fall into (see [DEEPENING.md](DEEPENING.md))
- A rough illustrative code sketch to ground the constraints — not a proposal, just a concrete anchor

Show this to the user, then immediately proceed to Step 2. The user reads and thinks while the sub-agents work in parallel.

### 2. Spawn sub-agents

Spawn 3+ read-only sub-agents in parallel, each with a fresh context window, so each produces a **radically different** interface for the deepened module. *(Only if the host runtime lacks a sub-agent tool, draft 3 genuinely distinct designs sequentially from scratch under each constraint rather than tweaking Design 1.)*

Give every sub-agent a separate technical brief (file paths, coupling details, dependency category from [DEEPENING.md](DEEPENING.md), what sits behind the seam) independent of Step 1's user-facing framing. Enforce read-only rules: **do not edit files, write scratch files into the repo, or spawn nested sub-agents**. Assign each agent a distinct design constraint:

- Agent 1: "Minimize the interface: aim for 1–3 entry points max. Maximise leverage per entry point without collapsing into an options bag."
- Agent 2: "Maximise flexibility: support varied callers and clean extension without leaking internals."
- Agent 3: "Optimise for the most common caller: make the default case trivial and hard to misuse."
- Agent 4 *(if Categories 3 or 4 apply)*: "Design around explicit ports and adapters for cross-seam dependencies."

Include both [SKILL.md](SKILL.md) vocabulary and `GLOSSARY.md` / `GLOSSARY-MAP.md` vocabulary in the brief so each proposal names things consistently with the architecture and domain language.

Each sub-agent outputs:

1. **Interface**: types, methods, params, plus invariants, ordering constraints, and error modes
2. **Usage example**: how callers use it in the common and edge cases
3. **Hidden complexity**: what the implementation absorbs behind the seam
4. **Dependency strategy**: ports and adapters per [DEEPENING.md](DEEPENING.md)
5. **Trade-offs**: where leverage is high, where it's thin, and what could be misused

### 3. Present and compare

Present designs sequentially so the user can absorb each one, then compare them concisely across five axes:

- **Depth**: leverage per unit of interface learned
- **Locality**: where change, bugs, and verification concentrate
- **Seam placement**: whether seams match real variation (no hypothetical ports)
- **Misuse resistance**: whether invalid states or call orders are hard or impossible to express
- **Migration cost**: how safely callers and tests can move to the new interface

After comparing, give your own opinionated recommendation: which design is strongest and why (or propose a concrete hybrid if elements combine cleanly). The user wants a strong read, not a neutral menu.
