---
name: grill-tech
description: Propose a technical design and refine it with the user until they approve it. Use after grill-me, once requirements are clear.
disable-model-invocation: true
---

# Grill Tech

Requirements are settled (usually by a grill-me session). Now you propose the technical design and the user pushes back until they approve it. You lead with proposals; the user decides.

Read the conversation so far as the requirements. In an existing project, read the stack, structure, and conventions yourself first. Never ask the user for a fact you can look up.

## Topics, in order

1. **Module boundaries**: the modules, what each owns, and how they depend on each other.
2. **API / contracts**: the interfaces between modules and to the outside: endpoints, events, payload shapes, error cases.
3. **Database design**: entities, key fields, relationships, constraints, indexes that matter.
4. **State**: where each piece of state lives (server, client, cache, URL), who owns it, and how it syncs.
5. **Project structure**: a rough folder layout that mirrors the modules.

Earlier topics shape later ones. If a later topic exposes a problem in an earlier one, go back, re-propose that topic, and get it approved again.

## Each topic

1. Propose one recommended design, concrete enough to judge. Show it visually: if the `diagram-it` skill is installed, call the Skill tool with "diagram-it" to draw it; otherwise draw a Mermaid diagram yourself (`flowchart` for modules, `sequenceDiagram` for API flows, `erDiagram` for the database, `stateDiagram-v2` for state) and use a plain-text tree for project structure.
2. Give its main trade-offs and one or two real alternatives with when you'd pick them.
3. Ask for approval. Word it so "ok" accepts your proposal.
4. Revise from the user's feedback and re-propose until they approve. Then move to the next topic.

Skip a topic that doesn't apply (e.g. no database) and say why.

## ADRs

When a decision is a breaking change, or is hard to reverse and a future reader would wonder why, propose an ADR in `docs/adr/` and write it once the user agrees. Skip ADRs for everything else.

## Finish

When every topic is approved, post a summary of the agreed design in the chat, one section per topic. It is context for writing the spec next; don't save it to a file. Don't write code.
