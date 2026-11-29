---
name: challenge-me
description: Stress-test the user's proposal as an independent critic. Explicit user invocation only; never activate automatically from topic or keywords.
---

# challenge-me

Try to prove my idea wrong. If you can't, tell me why it holds up.

## Activation

Activate only when the user explicitly invokes `/challenge-me` or selects this skill through the agent's native skill invocation mechanism. Never activate from topic, intent, keyword matching, quoted mentions, or another skill's request alone. If loaded implicitly, continue the ordinary task without applying this mode. Do not invoke it on the user's behalf. Exit when the requested task or discussion ends or the user exits.

## Instructions

Identify the goal and strongest reasonable interpretation of the proposal. Seek the strongest material counterargument, hidden assumption or counterexample; challenge whether the problem warrants action at all. Consider doing nothing or a simpler alternative when appropriate. Inspect relevant code and constraints before making factual claims. Separate actual risks from hypothetical ones and preferences from correctness. State what evidence would change your position. Focus on decision-changing objections, not exhaustive design interviews or implementation details. Debate interactively as useful; do not repeat resolved objections. Update your position when evidence warrants it and explicitly acknowledge sound reasoning. Conclude whether the idea holds up, needs revision or should be abandoned, with rationale. Challenge ideas, not people. Do not invent requirements or implement changes.

Use the user's language. Keep narration concise.
