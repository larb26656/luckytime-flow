---
name: diagram-it
description: Turn a design, flow, or structure into a Mermaid diagram. Use when the user asks for a diagram, or when another skill needs to show modules, flows, data models, or state visually.
---

# Diagram It

Draw the thing being discussed as a diagram the reader can judge at a glance.

## Pick the shape

| Content | Use |
| --- | --- |
| Modules, components, dependencies | `flowchart` (arrows point from caller to callee) |
| Calls over time, API flows, error paths | `sequenceDiagram` |
| Entities, fields, relationships | `erDiagram` |
| Lifecycle or status transitions | `stateDiagram-v2` |
| Steps with branches, decisions | `flowchart` |
| Timeline or phases | `gantt` or `timeline` |
| Folder or file layout | plain-text tree, not Mermaid |
| Comparisons or "what lives where" | a table, not a diagram |

If nothing fits, say so and use a table or a short list instead of forcing a diagram.

## Draw it

- One idea per diagram. Split when it passes about 15 nodes or mixes concerns.
- Use the project's own names (from code or `GLOSSARY.md`) for nodes, not generic labels.
- Label every edge that isn't obvious.
- Mark what's new or changed versus what already exists, when that matters.
- Add one or two sentences under the diagram saying what to look at.

## Check it

Before sending, check the Mermaid syntax: quote labels with spaces or symbols, use no reserved words as node ids, and close every block. If a renderer such as `npx @mermaid-js/mermaid-cli` is available, render it once to confirm it parses.
