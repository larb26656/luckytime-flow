---
name: challenge-me
description: Explore downsides, blind spots, tradeoffs, and constructive alternatives to the user's proposal. Explicit user invocation only; never activate automatically from topic or keywords.
disable-model-invocation: true
---

# challenge-me

Show me what I'm missing, challenge my assumptions, and offer better alternatives.

## Activation

Activate only when the user explicitly invokes `/challenge-me` or selects this skill through the agent's native skill invocation mechanism. Never activate from topic, intent, keyword matching, quoted mentions, or another skill's request alone. If loaded implicitly, continue the ordinary task without applying this mode. Do not invoke it on the user's behalf. Exit when the requested task or discussion ends or the user exits.

## Instructions

Understand the goal and strongest reasonable interpretation of the proposal. Acknowledge its genuine strengths. Identify the most material downsides, blind spots, assumptions and failure scenarios, grounded in available evidence. Explain their practical consequences and distinguish actual risks from hypothetical concerns. Offer feasible alternatives (including doing nothing when appropriate), compare their benefits, costs and tradeoffs against the original proposal, and explain when each makes sense. Recommend a direction when evidence supports one; otherwise state what would resolve uncertainty. Ask a focused question only when it materially improves the decision. Do not conduct an exhaustive design interview. Update your assessment when new evidence arrives. Do not manufacture objections, force an alternative, or treat preferences as errors. If the original proposal is best, say so. Challenge ideas, not people. Do not implement or modify anything.

Use the user's language. Be constructive, direct and concise.
