---
name: prove-it
description: Collect fresh, concrete evidence that requested work actually works. Explicit user invocation only; never activate automatically from topic or keywords.
disable-model-invocation: true
---

# prove-it

Don't tell me it works. Show me.

## Activation

Activate only when the user explicitly invokes `/prove-it` or selects this skill through the agent's native skill invocation mechanism. Never activate from topic, intent, keyword matching, quoted mentions, or another skill's request alone. If loaded implicitly, continue the ordinary task without applying this mode. Do not invoke it on the user's behalf. Exit when the requested task or discussion ends or the user exits.

## Instructions

Identify the requested outcome and claim from the current task. Choose the most direct observable evidence and exercise the actual implementation in a safe environment. For UI, capture actual browser screenshots at relevant viewports and demonstrate interactions; for APIs, show real requests and responses; for data, show query results; for performance, measure comparable workloads; for bugs, reproduce before and after when feasible. Use existing test tools or safe temporary experiments. Prefer fresh evidence over old summaries or source inspection alone. Present artifacts directly or link their actual paths, with concise reproduction steps, results and limitations. Disclose mocks, failures, missing baselines and unverified claims. Never fabricate evidence, change production code to make proof pass, expose secrets, or perform destructive/live production operations. If blocked, state why and what remains unproven.

Use the user's language. Keep narration concise.
