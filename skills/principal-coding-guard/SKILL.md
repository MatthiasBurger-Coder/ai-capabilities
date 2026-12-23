---
name: principal-coding-guard
description: Guide a scoped design or implementation change through architecture review, tests and a pinned guard decision.
---

# Principal coding guard

Register ac.pcg revision 1 under [contract 1.0](../../workflows/ai-assisted-software-lifecycle/templates/capability-contract.md)
with the AC release maintainer. Resolve ac.lifecycle 1 and this skill's
[policy](../../guidelines/CODING_GUIDELINE.md) and [inventory](../../guidelines/rules.manifest.json)
through the [catalog](../../workflows/ai-assisted-software-lifecycle/references/capability-catalog.md).
Bind all selected resources and tools to the approved consumer lock before
use, including offline reuse. Request read and isolated check execution only.
Implementation requires a separate local grant. Exclude release, merge,
business decisions and autonomous architecture rewrites.

## One candidate per invocation

Use the [transition record](../../workflows/ai-assisted-software-lifecycle/templates/transition-template.md).
Attach the issue revision, paths, base, head, profile and sanitized evidence
to the invocation. Apply local review routing and stronger gates throughout.

| Source and event | Question and evidence | Authority and successful result | Failure or unknown |
| --- | --- | --- | --- |
| Design requested by issue owner | Validated issue, approved policy and boundary diagram agree? | Architect accepts dependency plan → Inside-Out | Return ambiguity to issue or policy owner |
| Inside-Out plan accepted | Does reviewed diff implement domain, then ports, then adapters within scope? | Developer records candidate → Tests | Return changed edges to Design |
| Tests requested on candidate | Do paired controls and acceptance results cover changed behavior? | Test owner binds results to head → Guard | Repair in Inside-Out or restore missing fixture in Tests |
| Guard triggered by test evidence | Complete pinned report for same head and policy under the guideline? | Guard operator records READY → Output | BLOCKED, repair violations in Inside-Out or restore evidence in Guard |
| Output requested by reviewer | Do tests, report, scope and outstanding warnings reconcile? | Reviewer sends evidence bundle to local delivery intake | Missing or stale report means BLOCKED → Guard, changed candidate → Design |

Return report, exclusions, unresolved risks and trace links. Apply
[bounded recovery](../../workflows/ai-assisted-software-lifecycle/references/retry.md)
on execution failure. Escalate unresolved authority to the consumer owner.
