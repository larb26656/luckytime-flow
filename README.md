# luckytime-flow

<p align="center">
  <img src="assets/thumbnail.png" alt="luckytime-flow: a collection of reusable agent skills" width="700">
</p>

A collection of reusable agent skills, organized by topic.

## Install

Requires Node.js 22.20 or later. Run from the project where you want to use the skill:

```bash
npx skills add https://github.com/larb26656/luckytime-flow
```

Select the skills and agents when prompted. To install a specific skill, pass `--skill`:

```bash
npx skills add https://github.com/larb26656/luckytime-flow --skill push
npx skills add https://github.com/larb26656/luckytime-flow --skill squash-and-cleanup
npx skills add https://github.com/larb26656/luckytime-flow --skill design-preview
npx skills add https://github.com/larb26656/luckytime-flow --skill refactor-advice
```

## Skills

### Combo

These workflows compose separately installed [Matt Pocock skills](https://github.com/mattpocock/skills). Each checks its required skills before starting; if any are missing or inaccessible, it reports them and stops without installing anything.

| Skill | Description | Required skills |
| --- | --- | --- |
| [implement-and-pr](skills/combo/implement-and-pr/SKILL.md) | Implement a task, then prepare and create a pull request. | `implement`, `pr` |
| [implement-spec-pr](skills/combo/implement-spec-pr/SKILL.md) | Implement a spec with tickets on an integration branch, then prepare and create a pull request. Requires issue tracker setup. | `implement-spec`, `pr` |
| [spec-to-tickets](skills/combo/spec-to-tickets/SKILL.md) | Create a spec, then turn it into tickets. | `to-spec`, `to-tickets` |

### Engineering

| Skill | Description |
| --- | --- |
| [coding-playbook](skills/engineering/coding-playbook/SKILL.md) | Apply framework-independent guidelines when writing, reviewing, or refactoring code and tests. |
| [design-preview](skills/engineering/design-preview/SKILL.md) | Discuss and refine an implementation approach with diagrams, file structure, steps, and short code sketches. Discussion-only: confirmation does not trigger implementation. |
| [refactor-advice](skills/engineering/refactor-advice/SKILL.md) | Compare practical refactoring options grounded in existing code, with tradeoffs, impact, a recommendation, and incremental verification steps; advice-only by default. |
| [is-safe-to-remove](skills/engineering/is-safe-to-remove/SKILL.md) | Assess removal safety, dependencies, impact, risk, and confidence without changing or deleting anything; implementation is a separate task. |
| [trace-impact](skills/engineering/trace-impact/SKILL.md) | Trace the impact of function, interface, schema, or API changes through dependencies and callers, with source evidence and targeted test scenarios. |
| [pre-grill](skills/engineering/pre-grill/SKILL.md) | Autonomously investigate a task and prepare an evidence-grounded spec draft and decision brief for a subsequent grill; does not implement the task. |
| [plan-tests](skills/engineering/plan-tests/SKILL.md) | Propose a test plan for given source code or a method, then refine it with the user. Doesn't write tests. |
| [tdd](skills/engineering/tdd/SKILL.md) | Test-driven development through a red-green loop, one vertical slice at a time. Replaces [Matt Pocock's `tdd`](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd) and leaves testing philosophy to the project's own standards. Do not install both together, because the names collide. |
| [wtf](skills/engineering/wtf/SKILL.md) | Re-explain confusing concepts or code using simple mental models and concrete examples. |
| [woym](skills/engineering/woym/SKILL.md) | Share a concrete, informal preliminary approach for discussion. |
| [wayd](skills/engineering/wayd/SKILL.md) | Report work progress, decisions, verification, blockers, and next steps without modifying code. |
| [prove-it](skills/engineering/prove-it/SKILL.md) | Demonstrate completed work with fresh, reproducible evidence. |
| [teach-me](skills/engineering/teach-me/SKILL.md) | Teach technical concepts interactively. |
| [challenge-me](skills/engineering/challenge-me/SKILL.md) | Explore downsides, blind spots, tradeoffs and constructive alternatives. |
| [no-lie](skills/engineering/no-lie/SKILL.md) | Explicitly invoked audit of previous claims using directly inspected references, verdicts, and corrections. |
| [grill-tech](skills/engineering/grill-tech/SKILL.md) | Propose a technical design and refine it with the user until they approve it. Run after grill-me (Matt Pocock's), once requirements are clear; optionally uses diagram-it. |

The interaction skills `plan-tests`, `wtf`, `woym`, `wayd`, `prove-it`, `teach-me`, `challenge-me`, `no-lie`, and `grill-tech` require explicit user invocation (slash command or native skill selection). Topic or keyword matching alone must not activate them. This is an instruction-level convention; runtime enforcement depends on the agent. `pre-grill` likewise requires explicit invocation by the user or caller naming it.

### Design Ops

| Skill | Description |
| --- | --- |
| [diagram-it](skills/design-ops/diagram-it/SKILL.md) | Turn a design, flow, or structure into a Mermaid diagram. Use when the user asks for a diagram, or when another skill needs to show modules, flows, data models, or state visually. |
| [extract-element](skills/design-ops/extract-element/SKILL.md) | Extract element bounds and text from images, then regenerate reusable visual assets with Codex imagegen. |
| [html-explainer](skills/design-ops/html-explainer/SKILL.md) | Draft and review an explanation before creating a standalone HTML explainer with Pele-rendered diagrams. |

### Database

| Skill | Description |
| --- | --- |
| [database-migration-planning](skills/database/database-migration-planning/SKILL.md) | Assess whether existing data needs migration and plan compatible, verifiable changes across databases and object storage. |
| [gen-query](skills/database/gen-query/SKILL.md) | Generate database-specific SQL or NoSQL queries from business requirements and inspected entities, with brief join explanations; never execute them. |

### Git

| Skill | Description |
| --- | --- |
| [push](skills/git/push/SKILL.md) | Stage, commit, and push changes to the current branch using a Conventional Commit message. |
| [squash-and-cleanup](skills/git/squash-and-cleanup/SKILL.md) | Squash a work branch into a target branch and clean up approved branches after explicit plan confirmation. |

### Argo CD

| Skill | Description |
| --- | --- |
| [create-application](skills/argo-cd/create-application/SKILL.md) | Create a Kubernetes workload from repository-managed manifests. |
| [create-helm-application](skills/argo-cd/create-helm-application/SKILL.md) | Deploy or configure a Helm chart using the project's deployment workflow. |
| [expose-application](skills/argo-cd/expose-application/SKILL.md) | Expose an application using the project's ingress or gateway and TLS conventions. |
| [secret-readme](skills/argo-cd/secret-readme/SKILL.md) | Document external Secret requirements and safe provisioning. |

### Setting up `AGENTS.md` for GitOps

In the target repository, document the actual deployment conventions in the
applicable `AGENTS.md` before using these skills. Inspect the existing
configuration and documentation first; omit unknown or inapplicable items
instead of copying example values as facts.

- **Delivery and layout:** where Applications, manifests, Helm values, and
  environment overlays live; which repository and revisions deploy to which
  environments; how resources are registered and reconciled.
- **Safety and ordering:** sync, pruning, self-healing, namespace creation,
  CRD/controller dependencies, sync waves, and any approval requirements.
- **Workloads and images:** namespace, naming, registry, image pull, and
  configuration conventions.
- **Exposure:** the ingress or gateway controller and resource types, route
  ownership, TLS and issuer workflow, cross-namespace rules, and auth/CORS
  policies. Refer to existing configuration rather than duplicating hostnames.
- **Secrets:** approved encrypted or external secret systems, ownership,
  provisioning and documentation locations, and what must never be committed.
  Do not put credentials or secret values in `AGENTS.md`.
- **Verification:** exact render and validation commands for each deployment
  type, plus restrictions on cluster access and live changes.

Keep `AGENTS.md` concise and link to the authoritative manifests and
documentation; record project-specific exceptions there, not inside the
reusable skills. If a required decision is undocumented, inspect the repo or
ask rather than assuming a default.

## Adding a skill

Place each skill in `skills/<category>/<skill-name>/SKILL.md`. Include a YAML frontmatter `name` and `description`, followed by the agent instructions. Explicit-only or side-effecting workflow skills set `disable-model-invocation: true`. Skill names must be unique across the repository. Add each skill directory to the matching plugin’s `skills` list in `.claude-plugin/marketplace.json` so the installer displays it in the correct group.

To check which skills the CLI discovers locally:

```bash
npx skills add . --list
```
