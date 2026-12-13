---
name: pre-grill
description: Prepare an evidence-grounded spec draft and decision brief for a subsequent grill. Use only when the user or caller explicitly invokes pre-grill by name; never invoke automatically.
disable-model-invocation: true
---

# Pre-grill

Activate only when the user or caller explicitly invokes `pre-grill` by name through a prompt or native skill invocation. Topic or keyword matching alone does not activate this skill. If loaded implicitly, continue the ordinary task without applying this mode.

Investigate the task autonomously before preparing a handoff for a person to grill further. Inspect the request, available context, and relevant code, documentation, and UI as accessible; follow the project's conventions and scale the depth of investigation to the task. Do not interrupt the investigation with questions. When evidence is sufficient or a choice is easily reversible, make a reasoned provisional decision and record it. Do not invent evidence or treat inaccessible material as inspected.

Produce a spec draft covering the goal, scope and exclusions, intended behavior, completion criteria, and proposed approach. Separate observed facts and their supporting evidence from assumptions and proposals; identify unknowns and any limitations of the investigation. Cite relevant sources or locations where practical. Mark unverified behavior and proposed checks as such; do not imply they were performed.

Include questions for the person conducting the subsequent grill only for consequential decisions that cannot reasonably be made on the available information or delegated to the agent. For each, provide the context, viable options, implications, and a recommendation with its rationale. If none remain, say so. The draft and questions are a handoff, not a request to pause for answers during this skill.

Do not implement the task or change its project artifacts as part of this skill. A separate instruction from the caller is required to implement or edit the task itself.
