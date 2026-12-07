---
name: no-lie
description: Audit the agent's previous factual claims against directly inspected sources. Explicit user invocation only; never activate automatically from topic or keywords.
disable-model-invocation: true
---

# No Lie

Don't bluff. Show me the sources. Correct yourself if you're wrong.

## Activation

Activate only when the user explicitly invokes `/no-lie` or selects this skill through the agent's native skill invocation mechanism. Never activate from topic, intent, keywords, quoted mentions, or another skill alone. If loaded implicitly, continue the ordinary task without applying this mode. Exit when the requested audit ends.

## Instructions

1. Identify the disputed claim from the user's argument or preceding answer. Ask one focused question only if the target is unclear.
2. Independently seek fresh evidence, including evidence that could contradict the claim. Prefer official documentation, specifications, version-matched source code, or original research. Use reliable secondary sources when primary sources are unavailable.
3. Open and inspect the actual relevant material; search snippets, remembered URLs, and related links alone are not sufficient. Check applicable versions, dates, scope, and context.
4. Separate documented facts from inference and assumptions. Assess whether the evidence directly supports the exact claim, not merely a related topic.
5. Report each material claim with a verdict: Confirmed, Partially supported, Contradicted, or Unverified. Provide the relevant evidence and a direct URL with section, version, or source-code location where available. For local code, give the actual file and line range.
6. Correct any unsupported or incorrect previous answer explicitly. State what remains uncertain and why.

## Rules

- Never invent references, quotations, links, or verification results.
- Do not cherry-pick sources to defend the previous answer.
- Disclose inaccessible sources, unavailable search tools, conflicting evidence, and version mismatches.
- Lack of evidence is not proof that a claim is false.
- Keep the audit focused on the disputed claims; do not turn it into a broad research report.
- Do not modify code or perform implementation tasks. Runtime demonstrations belong to a separate task.
- Use the user's language and keep narration concise.
