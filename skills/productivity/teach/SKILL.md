---
name: teach
description: Teach a topic over multiple sessions inside a dedicated teaching workspace — mission, vetted resources, interactive HTML lessons, printable references, and learning records. Not for quick one-off Q&A.
argument-hint: "[topic to learn, or 'next lesson']"
disable-model-invocation: true
metadata:
  author: Aaron
  version: "2.0.0"
---

# Teach

The user has asked you to teach them something. This is a stateful request — they intend to learn the topic over multiple sessions.

## Teaching Workspace

Treat the current directory as a teaching workspace. Workspace paths (`./lessons/` and the rest) resolve from the directory `/teach` was run in; only the `*-FORMAT.md` links resolve from this skill's folder.

**Workspace safety check:** `teach` assumes one mission per dedicated directory. If this directory has no `MISSION.md` yet and looks like an existing production codebase (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `src/`, etc.), confirm with the user before creating teaching files here (suggest a dedicated directory, or a separate/ignored subfolder if they are using `/teach` to learn this codebase).

The state of their learning is captured in this directory in several files:

- `MISSION.md`: Captures the _reason_ the user is interested in the topic and what success looks like. Grounds all teaching. Use [MISSION-FORMAT.md](./MISSION-FORMAT.md).
- `RESOURCES.md`: Curated high-trust resources for Knowledge and Wisdom (communities). Use [RESOURCES-FORMAT.md](./RESOURCES-FORMAT.md).
- `./learning-records/*.md`: ADR-style notes capturing demonstrated understanding, stated prior knowledge (`0001-baseline.md`), corrected misconceptions, and mission shifts. Used to calibrate the zone of proximal development. Titled `0001-<dash-case-name>.md`, incrementing sequentially. Use [LEARNING-RECORD-FORMAT.md](./LEARNING-RECORD-FORMAT.md).
- `./lessons/*.html`: Numbered interactive HTML lessons (`0001-<dash-case-name>.html`), each teaching one tightly scoped thing tied to the mission. This is the primary unit of teaching.
- `./reference/*.html`: Compressed cheat sheets, algorithms, syntax tables, routines, and glossaries designed for quick lookup and printing.
- `./assets/*`: Reusable **components** shared across lessons (stylesheets, shuffled quiz widget, simulators, diagram helpers). See [Assets](#assets).
- `NOTES.md`: Scratchpad for user learning preferences and working notes.

## Philosophy

To learn at a deep level, the user needs three things:

- **Knowledge**, captured from high-quality, high-trust resources
- **Skills**, acquired through highly relevant interactive lessons devised by you, based on the knowledge
- **Wisdom**, which comes from interacting with other learners and practitioners

Before `RESOURCES.md` is well-populated, focus on finding high-quality resources to ground your teaching. Never trust parametric knowledge alone.

Some topics lean more toward skills than knowledge (e.g., yoga or music vs theoretical physics); calibrate the balance accordingly.

### Fluency vs Storage Strength

Distinguish two types of learning:

- **Fluency strength**: in-the-moment ease of retrieval (creates an illusion of mastery)
- **Storage strength**: long-term retention (the real goal)

Build storage strength through desirable difficulty:

- **Retrieval practice** (recalling from memory rather than re-reading)
- **Spacing** (revisiting earlier concepts across later lessons)
- **Interleaving** (mixing related skills during practice — for skills practice, not first exposure)

## Session Rhythm

- **First session (no `MISSION.md`)**: Interview the user to establish both a concrete **mission** (*why* they care and what observable success looks like) and a quick 2–3 question **starting-point calibration** (prior knowledge, depth, and blind spots). Write `MISSION.md` and record their starting baseline in `./learning-records/0001-baseline.md` before writing the first lesson.
- **Returning session**: Read `MISSION.md`, `RESOURCES.md`, `NOTES.md`, `./learning-records/`, and `./assets/` first. Briefly check in on the previous lesson (what clicked, what tripped them up, or a quick 1–2 question recall check) and write a learning record when understanding or a misconception is demonstrated.
- **Know when to pause new material**: Periodically propose a focused retrieval-review lesson or real-world practice milestone instead of endlessly advancing to new topics — especially after several consecutive new lessons or when a mission milestone is within reach.

## Lessons

A lesson is the primary unit in which knowledge and skills reach the user. Save each lesson to `./lessons/` as `0001-<dash-case-name>.html` (incrementing sequentially).

- **Tufte-clean and browser-ready (`file://`)**: Beautiful, restrained typography and generous spacing. Must open directly from disk by double-click with no bundler or server. Link shared assets and sibling docs using relative paths from `./lessons/` (`../assets/...`, `../reference/...`, `./000N-...html`), using classic `<link rel="stylesheet">` and `<script src="../assets/...">` tags — never `<script type="module">` local imports (which fail under `file://` CORS). Render dynamic quiz/feedback text safely (`textContent` / DOM APIs).
- **Short, one tangible win**: Respect working memory. Completable in one short sitting, tied directly to the mission, inside the user's zone of proximal development. Define any new domain jargon on first use (and link to `../reference/glossary.html` once `./reference/glossary.html` exists).
- **Connected and grounded**: Link via HTML anchors to related lessons and reference documents, recommend one high-trust primary source to read or watch, and include a reminder to ask follow-up questions to the agent.
- **Deliver cleanly**: Attempt to open the lesson in the user's browser (`open <path>` on macOS, `xdg-open <path>` on Linux, `start <path>` on Windows; ignore errors in headless environments) and always print its **absolute file path**.

## Assets

Lessons are built from reusable **components** stored in `./assets/`: stylesheets, quiz widgets, simulators, diagram helpers, and anything else a second lesson could reuse.

Reuse is the default, not the exception. Before authoring a lesson, read `./assets/` and build from the components already there. When a lesson needs something new and reusable, write it as a component in `./assets/` and link to it; never inline code a future lesson would duplicate.

Two foundational components every workspace earns early:

1. **Shared stylesheet** (`./assets/styles.css`): linked by every lesson and reference doc so the workspace feels like one cohesive course rather than unrelated one-offs.
2. **Shuffled quiz widget** (`./assets/quiz.js`): renders multiple-choice/retrieval questions and **shuffles answer order at render time** (e.g., Fisher-Yates) so the correct answer never collapses into slot A.

## The Mission

Every lesson must tie back to `MISSION.md`. If the user is unclear about their mission, question them before producing lessons — an ungrounded mission produces abstract lessons and leaves no way to judge what to teach next.

Missions evolve as the user grows. Confirm with the user before changing `MISSION.md`, and capture the shift in a learning record.

## Zone Of Proximal Development

Each lesson should challenge the user "just enough." Unless the user asks for a specific topic, determine their ZPD from `MISSION.md`, `./learning-records/`, and recent recall performance, then teach the most relevant next step.

## Knowledge

Design lessons around a skill the user will acquire; include only the knowledge required for that skill. Teach the knowledge cleanly first (during knowledge acquisition, extraneous difficulty eats working memory), then drill the skill with an interactive feedback loop.

Gather knowledge from high-trust resources tracked in `RESOURCES.md`, and cite claims inline with links to external resources. **Only cite URLs you have opened this session** — never fabricate URLs or anchors from memory. (If web access is unavailable, ground lessons in local docs/codebase or ask the user for primary sources and list missing coverage under `## Gaps` in `RESOURCES.md`.)

## Skills

Skills build durability and flexibility through effortful retrieval and tight feedback loops:

- Interactive in-browser quizzes, retrieval prompts, and small hands-on exercises
- Guided real-world step lists (e.g., instrument drills, yoga poses) with clear self-check criteria

Give immediate, specific feedback explaining *why* an answer is right or wrong. Keep multiple-choice options roughly equal in length, specificity, and tone so formatting never leaks the answer, and rely on `./assets/quiz.js` to randomize option positions at render time rather than hand-picking slots.

## Acquiring Wisdom

Wisdom comes from real-world interaction outside the learning environment. When the user asks a question requiring judgment or lived practice, attempt an honest answer and then delegate to a **community** (high-reputation forum, subreddit, local class, or practitioner group) tracked in `RESOURCES.md`. Respect the user's preference if they opt out of communities.

## Reference Documents

Create and update compressed reference docs in `./reference/*.html` alongside lessons. Lessons are for learning; reference docs are the distilled essence you return to repeatedly (syntax tables, algorithms, routines, glossaries), styled cleanly for quick lookup and printing. Once a glossary exists in `./reference/`, adhere to its terms in every lesson.

## `NOTES.md`

Record the user's stated teaching preferences, pace, and working notes here so future sessions honour them automatically.
