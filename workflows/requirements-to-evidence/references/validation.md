# Stage checks and corrective routes

[Story #47](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/47) · [Owning workflow](../WORKFLOW.md)

On each transition run applicable [record checks](issue-dictionary.md) against [rendered fields](issue-master.md). Apply the existing [control record](../../ai-assisted-software-lifecycle/templates/control-record.md) to each finding. Record stage, field or ID, failed condition, severity, evidence, owner and required correction. Warnings allow independent work. Blockers hold the affected transition. Unavailable checks stay NOT_RUN with required qualification blocked.

| Stage and input | Result and reason | Correction and authority |
| --- | --- | --- |
| Intake, actor reports typo with expected spelling | Accept facts, implementation revision pending | Author supplies location if missing. No verification claim |
| Intake, established FR-002 | Valid legacy key. Similar title only warns | Retain identity and send possible duplicate to [comparison](equivalence.md) |
| Registration, repeated BUG-01 or unknown XYZ-01 | Block allocation, duplicate or unrecognized namespace | Registry owner resolves prior identity or assigns supported key |
| Refinement, missing mandatory epic or cyclic A → B → A | Block selection, ownership or order unresolved | Planner restores parent or removes cycle with recorded decision |
| Refinement, “When setup fails” alone, “fast” alone or orphan criterion | Block missing response, measurable bound or parent | Requirement owner supplies observable effect, sourced conditions and link |
| Refinement, unlinked scenario or inferred cause stated as fact | Block missing trace or proof | QA restores criterion ID. Analyst restores hypothesis label without changing literal observation |
| Start, missing readiness decision | Block unauthorized execution | Obtain actual local gate record |
| Completion, closed issue cites old scenario or no proof | Block claim despite ticket state | Owner reconciles issue, restores revision links and requests current results |
| Completion, inaccessible runner | Unavailable, affected scope blocked | Environment owner restores access or supplies permitted equivalent proof |

Example changed AC1 and independent AC2 → [impact record](impact.md) → check the original GOV-1401 guard for AC1 alone. Resolve [both directions](trace-links.md) between requirement revision, criterion, issue, check, implementation, environment and evidence. Keep AC2's justified result. Only [qualification](qualification.md) can assess execution. Forms express required fields and choices. Consumer validators check links, uniqueness and graph structure. Humans judge obligations, conflicts and authority.

Acceptance references · TC-GOV-4701 · TC-GOV-4702 · TC-GOV-4703
