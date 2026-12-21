# HTML Report Format

The architectural review is rendered as a single self-contained HTML file in the OS temp directory. Tailwind and Mermaid both come from CDNs, with a small fallback CSS layer so the file stays readable offline. Mermaid handles graph-shaped diagrams reliably; hand-built divs and inline SVG handle editorial visuals (mass diagrams, cross-sections, collapse visuals). Mix the two: don't lean on Mermaid for everything, or the report looks generic.

## Scaffold

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Architecture review for {{repo name}}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral", securityLevel: "strict" });
    </script>
    <style>
      /* Fallback base styles if CDNs are unreachable, plus custom SVG helpers. */
      body { margin: 0; font-family: ui-sans-serif, system-ui, -apple-system, sans-serif; background: #fafaf9; color: #0f172a; line-height: 1.5; }
      main { max-width: 64rem; margin: 0 auto; padding: 3rem 1.5rem; }
      article { background: #fff; border: 1px solid #e2e8f0; border-radius: 0.75rem; padding: 1.5rem; margin-bottom: 2rem; }
      .seam { stroke-dasharray: 4 4; }
      .leak { stroke: #dc2626; }
      .deep { background: linear-gradient(135deg, #0f172a, #1e293b); }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

**Escaping rules:**

- Always HTML-escape `<`, `>`, and `&` in code identifiers, file paths, and hand-built SVG/HTML labels (e.g., `Result&lt;Order, Error&gt;`).
- Keep `securityLevel: "strict"` and always quote Mermaid node labels containing special characters such as generics, parentheses, or brackets (e.g., `A["OrderRepo&lt;T&gt;"]` or `A["OrderRepo (SQL)"]`) so Mermaid never parses them as HTML tags or syntax errors.

## Header

Repo name, scanned scope, date, and a compact legend: solid box = module, dashed line = seam, red arrow = leakage, thick dark box = deep module. No introduction paragraph. Straight into the candidates.

## Candidate card

The diagrams carry the weight. Prose is sparse, plain, and uses the vocabulary from the `codebase-design` skill without ceremony.

Each candidate is one `<article id="candidate-N">` (so `#top-recommendation` can link to `#candidate-N`):

- **Title**: short, names the deepening (e.g. "Collapse the Order intake pipeline").
- **Badge row**: recommendation strength (`Strong` = emerald, `Worth exploring` = amber, `Speculative` = slate), plus the dependency category from [../codebase-design/DEEPENING.md](../codebase-design/DEEPENING.md):
  - `in-process` — pure computation / in-memory state, no I/O
  - `local-substitutable` — real local stand-in exists (e.g. PGLite, temp filesystem)
  - `ports & adapters` — remote service you own; port at seam + prod/in-memory adapters
  - `mock` — third-party external service; injected port + mock adapter in tests
- **Files**: monospaced list with concrete paths / key symbols verified in source (`font-mono text-sm`).
- **Before / After diagram**: the centrepiece. Two columns, side by side. See patterns below.
- **Problem**: one sentence. What hurts.
- **Solution**: one sentence. What changes.
- **Wins**: bullets, ≤6 words each. e.g. "Tests hit one interface", "Pricing logic stops leaking", "Delete 4 pass-through shells".
- **ADR callout** (if applicable): one line in an amber-tinted box.

No paragraphs of explanation. If the diagram needs a paragraph to be understood, redraw the diagram.

If no strong deepening candidates exist in the scanned scope, render a single summary card explaining which modules are already deep and well-seamed (rather than inventing weak cards).

## Diagram patterns

Pick the pattern that fits the candidate. Mix them. Don't make every diagram look the same. Variety is part of the point.

**Before** diagrams may show raw existing class/file names (`OrderHandler`, `OrderRepo`) so the collapse is concrete; **After** diagrams and card prose use the domain module name from `GLOSSARY.md` + `codebase-design` vocabulary.

### Mermaid graph (the workhorse for dependencies / call flow)

Use a Mermaid `flowchart` or `graph` when the point is "X calls Y calls Z, and look at the mess." Wrap it in a Tailwind-styled card so it doesn't feel parachuted in. Use `classDef` / `class` to style **nodes** (e.g. dark fill for a deep module) and `linkStyle <edgeIndex>` to colour leakage **arrows** red (0-indexed in declaration order — in Mermaid, `classDef` styles nodes, not edges). Sequence diagrams work well for "before: 6 round-trips; after: 1."

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
flowchart LR
  A["OrderHandler"] --> B["OrderValidator"]
  B --> C["OrderRepo"]
  C -.leak.-> D["PricingClient"]
  linkStyle 2 stroke:#dc2626,stroke-width:2px,color:#dc2626
  classDef deep fill:#0f172a,stroke:#0f172a,color:#f8fafc
  </pre>
</div>
```

### Hand-built boxes-and-arrows (when Mermaid's layout fights you)

Modules as `<div>`s with borders and labels. Arrows as inline SVG `<line>` or `<path>` elements positioned absolutely over a relative container. Reach for this when you want the "after" diagram to feel like one thick-bordered deep module with greyed-out internals, since Mermaid won't render that with the right weight.

### Cross-section (good for stacked pass-through indirection)

Stack horizontal bands (`h-12 border-l-4`) to show call-stack hops a request passes through. Before: 6 thin bands each doing nothing. After: 1 thick band labelled with the consolidated module responsibility.

### Mass diagram (good for "interface as wide as implementation")

Two rectangles per module: one for interface surface area, one for implementation. Before: interface rectangle is nearly as tall as the implementation rectangle (shallow). After: interface rectangle is short, implementation rectangle is tall (deep).

### Call-graph collapse

Before: a tree of function calls rendered as nested boxes. After: the same tree collapsed into one box, with the now-internal calls shown faded inside it.

## Style guidance

- Lean editorial, not corporate-dashboard. Generous whitespace. Serif optional for headings (`font-serif` works well with stone/slate).
- Colour sparingly: one accent (emerald or indigo) plus red for leakage and amber for warnings.
- Keep diagrams ~320px tall so before/after sits comfortably side by side without scrolling.
- Use `text-xs uppercase tracking-wider` for module labels inside diagrams, so they read as schematic, not as UI.
- The only scripts are the Tailwind CDN and the Mermaid ESM import. The report is otherwise static: no app code, no interactivity beyond Mermaid's own rendering.

## Top recommendation section

One larger card. Candidate name, one sentence on why, and an anchor link (`href="#candidate-N"`) to its card. That's it.

## Tone

Plain English, concise, with architectural nouns and verbs drawn strictly from the `codebase-design` skill. Concision is not an excuse to drift.

**Use exactly:** module, interface, port, implementation, depth, deep, shallow, seam, adapter, leverage, locality.

**Never substitute for those concepts:** component, service, unit (for `module`) · API, signature (for `interface`) · boundary (for `seam`). Only use *wrapper* or *layer* when specifically describing pass-through indirection being collapsed into a deeper `module` — never as a synonym for a real `module`.

**Phrasings that fit the style:**

- "Order intake module is shallow: interface nearly matches the implementation."
- "Pricing leaks across the seam."
- "Deepen: one interface, one place to test."
- "Two adapters justify the seam: HTTP in prod, in-memory in tests."

**Wins bullets** name the gain in glossary terms: *"locality: bugs concentrate in one module"*, *"leverage: one interface, N call sites"*, *"interface shrinks; implementation absorbs pass-throughs"*. Don't write *"easier to maintain"* or *"cleaner code"*, because those terms aren't in the glossary and don't earn their place.

No hedging, no throat-clearing, no "it's worth noting that…". If a sentence could be a bullet, make it a bullet. If a bullet could be cut, cut it. If a term isn't in the `codebase-design` glossary, reach for one that is before inventing a new one.
