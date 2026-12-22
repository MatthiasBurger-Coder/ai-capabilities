# Progressive issue detail and resumption

[Story #46](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/46) · [Owning workflow](../WORKFLOW.md)

Use one [English master](issue-master.md) for all ten kinds. Consume [intake](../../ai-assisted-software-lifecycle/references/intake.md), [defect](../../ai-assisted-software-lifecycle/references/defect-risk.md) or [option](../../ai-assisted-software-lifecycle/references/option-assessment.md) decision, [verification scope](../../ai-assisted-software-lifecycle/references/verification-scope.md) and [allowance](../../ai-assisted-software-lifecycle/references/budget.md). Load only missing applicable sections. Preserve source facts, derived suggestions and actual decisions separately. Compare revisions before asking again.

| Source and event | Required context | Owner and exit |
| --- | --- | --- |
| Intake → reported | Problem, expected outcome and known observation | Triage classifies, or asks one material question such as which operation failed |
| Refinement → scope selected | Relevant EARS, linked scenario and readiness record. Add parent and dependencies where applicable | Product and local gate decide or hold the unresolved scope |
| Execution → authorized start | Candidate, authority, remaining allowance, constraints and recovery | Implementer records actual effect or checkpoint |
| Verification → evidence supplied | Applicable local checks, results, environment and open claims | Verifier reports coverage for acceptance or specifies missing evidence |

**Light.** A typo with location and expected spelling needs one wording rule, linked before/after example and proportional readiness at refinement. No diagnostic history. **Standard.** A normal recovery story adds dependencies, error example and test scope. **Extended.** Recurrence, changing interfaces or live effects add diagnostic history, decision owners, vetoes and recovery. No automatic RCA ticket. Report context usage as measured, estimated or unknown. Unknown for these illustrations.

[W1](../../ai-assisted-software-lifecycle/templates/pilot-record.md#w1-observation-and-decision) moves Standard → Extended on recurrence. Keep command, version and recovery history. Budget exhausted → no further model calls. Missing live consent independently prevents execution. Summary for the operator: no system changes, trace and independent comparison missing, TSW operator owns resumption with allowance and applicable grant. A retry reuses valid fields and requests only the missing observation.

Acceptance references · TC-REQ-4601 · TC-REQ-4602 · TC-REQ-4603
