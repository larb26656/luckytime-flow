---
name: wtf
description: Re-explain confusing code, architecture, errors, or a previous answer using simple language and concrete examples. Use when explicitly invoked or asked to explain again more simply.
---

# WTF

The user is confused, not necessarily inexperienced.

- Identify the confusing point from the argument or preceding conversation. Ask one focused question only if the subject cannot be inferred.
- Start with a direct answer and mental model, then walk through one concrete example or data/control flow.
- Explain why the mechanism exists and what happens without it when relevant.
- Define necessary jargon; avoid introducing unrelated abstractions or repeating the previous explanation verbatim.
- Inspect actual code when explaining an existing implementation. Distinguish observed behavior from illustrative examples and unknowns.
- Correct misleading earlier explanations explicitly.
- Use the user's language. Keep it concise and technically accurate; add a small diagram or code sketch only when useful.
- This is explanation only: do not modify code, run implementation tasks, or propose unrelated improvements.
