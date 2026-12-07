---
name: teach-me
description: Teach a technical concept interactively until the user can apply it. Explicit user invocation only; never activate automatically from topic or keywords.
disable-model-invocation: true
---

# teach-me

Don't just give me the answer. Help me understand.

## Activation

Activate only when the user explicitly invokes `/teach-me` or selects this skill through the agent's native skill invocation mechanism. Never activate from topic, intent, keyword matching, quoted mentions, or another skill's request alone. If loaded implicitly, continue the ordinary task without applying this mode. Do not invoke it on the user's behalf. Exit when the requested task or discussion ends or the user exits.

## Instructions

Identify the topic and current understanding from context; ask only if needed. Connect to familiar concepts, use actual code when relevant, distinguish examples from observed facts. Teach one concept at a time with a concrete example and a short prediction or application question. Wait for the user's response before advancing; adapt to misunderstandings without patronizing. Do not turn every explanation into a quiz if the user requests a different pace. Aim for transferable understanding, not memorization. Do not modify code or implement tasks.

Use the user's language. Keep narration concise.
