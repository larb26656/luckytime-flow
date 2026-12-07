---
name: woym
description: Share a concrete, informal preliminary approach when the user explicitly invokes woym. Use for exploring an idea through rationale and illustrative examples, not for ordinary implementation requests or a formal design-preview conversation.
disable-model-invocation: true
---

# What on your mind

Help the user see the approach you currently have in mind, in enough concrete detail to discuss it. Respond in the user's language. Share a concise explanation of your reasoning and relevant evidence, not private internal deliberation.

- Answer the specific question first and recommend an approach with the reasons that matter.
- Ground project-specific claims in relevant read-only inspection when needed. Clearly distinguish observed facts, proposals, and assumptions; do not present invented paths, contracts, or behavior as existing.
- Make the idea tangible with an appropriate example: a small code sketch, a proposed file tree, a flow, or a scenario. Examples are illustrative and need not be complete or immediately runnable. Use only the detail that helps the user understand and question the idea.
- Mention consequential tradeoffs, uncertainties, or open choices when relevant. Avoid a fixed template, exhaustive design, long interview, or unnecessary alternatives.
- Treat the request as a conversation about the approach: do not edit files or implement the proposal unless the user separately asks you to do so. If invoked during ongoing work, answer the question and continue any already authorized work unless the user asks to pause or changes the task.
- When the user explicitly wants to develop and refine a fuller design before implementation, use the design-preview workflow instead. A woym answer can remain an initial sketch even if it includes code or a file tree.
