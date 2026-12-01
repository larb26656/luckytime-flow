---
name: html-explainer
description: Create a standalone HTML explainer for sharing, presenting, or preparing a discussion about an ad hoc topic, library, system, incident, or proposal. Use when the user wants an explanation as an HTML page or a visual briefing; draft the actual narrative for the user to proof before creating the HTML. Do not trigger for ordinary questions that only need an answer in chat.
---

# HTML explainer

Create an accurate, readable, single-file HTML explainer shaped around the topic, audience, and purpose. Keep the presentation standards consistent without imposing a fixed content template.

## Workflow

1. Identify the subject, audience, intended use, and desired depth from the request and available context. Ask only for missing information that would materially change the explanation; otherwise make reasonable assumptions.
2. Research enough to explain the subject accurately. For project-specific behavior, inspect the relevant source and configuration, including actual dependency versions. For external libraries or other changeable facts, consult authoritative sources. Distinguish observed facts, inferences, and unknowns. Do not invent examples, capabilities, or evidence.
3. Draft the **narrative script in chat** for the user to proof. Give enough actual wording, examples, and proposed diagram descriptions to assess the substance and flow, not merely an outline. Adapt structure and length to the subject and audience. Identify sources and unresolved questions where useful.
4. Stop and ask the user to review the draft. Revise it as requested. Do not create the HTML until the user explicitly indicates satisfaction or approves proceeding. Approval to create the skill does not count as approval of a future explainer's script.
5. Once approved, use [assets/starter.html](assets/starter.html) as the starting point for the HTML. Replace the example content and metadata with the approved narrative, retaining only components that serve the subject. Adapt the layout and styles as needed. Preserve the approved meaning; if implementation reveals a substantive change is needed, explain it and ask the user before making that change. Minor wording and layout refinements that preserve meaning are fine.
6. Open the resulting file in a browser and inspect it at desktop and narrow viewport widths. Verify diagrams, code, overflow, links, and legibility; fix issues found. If browser verification is unavailable, say what could not be checked.

## Output and visual standards

- Produce one self-contained HTML file with inline CSS, scripts if needed, and embedded visual assets. It should open directly in a browser without network access. Use system font stacks with Thai and English coverage; no external fonts, CDNs, or runtime dependencies by default.
- Default to `docs/explainers/<descriptive-topic>.html` under the project root. Respect an existing documentation convention or an explicit user destination. Inspect any existing file before writing; avoid overwriting unrelated content.
- Use responsive semantic HTML, accessible contrast, visible focus states, and a readable content width. Start with body text around 16–18px and comfortable line height; use a restrained type scale and spacing. Ensure code and tables remain usable on small screens. Provide print styles when useful.
- Choose a visual style appropriate to the subject and audience while maintaining consistent typography, spacing, and treatment of common elements. Use diagrams, tables, examples, callouts, and interaction only where they improve understanding. Do not force a fixed set or order of sections.
- The starter is a visual and technical baseline, not a required content structure. Remove all sample text, placeholder metadata, and unused example components from the delivered file. Check the finished page for leftovers.
- Keep sources and relevant project references available in the page when they help readers verify claims. Links may point outside the file; the explainer itself must remain readable offline. Avoid including secrets or unnecessary sensitive information.

## Diagrams with Pele

Use Mermaid syntax for diagrams when it helps, and render it with Pele at creation time. Embed the resulting SVG directly in the HTML, and retain the Mermaid source in a clearly labelled non-rendered element or comment for later edits. Provide a text explanation or accessible label for each diagram. Verify actual rendering and legibility, particularly at narrow widths; static SVG does not reflow like Pele's browser `mount()`.

Use an available local Pele installation or temporary tooling outside the project rather than adding a project dependency solely for an explainer. If Pele is unavailable, resolve the tooling if possible; otherwise tell the user the diagram could not be rendered with Pele instead of claiming it was. Check Pele compatibility for the syntax used; Mermaid features such as HTML labels may not be supported.

## Delivery

Link the completed HTML file, briefly describe what it covers, and report the verification performed and any material limitations. Do not create or send messages to other people as part of this workflow.
