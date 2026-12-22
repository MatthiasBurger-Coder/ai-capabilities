# Work classification before review

[Story #20](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/20) · [Owning workflow](../WORKFLOW.md)

At intake or material change, apply the first matching row to each unresolved scope before [review selection](../WORKFLOW.md#review-selection). Record rule, event source, observed state, reason, owner, minimal evidence and next skill in the [work record](../templates/work-record-template.md). Inspect links and policy before loading specialist context.

| Rule and source | Guard and minimum evidence | Authority, result and next route |
| --- | --- | --- |
| I1 Active harm or duty | Credible loss, security exposure or binding deadline from incident or policy? | Service owner escalates immediately and contains within authority. Preserve the duty and continue assessment after stabilization |
| I2 Repeated request | Verified equivalence link to active work with same scope, revision and policy? | Coordinator attaches new evidence to the ticket and stops duplicate analysis. Changed facts reopen affected assessment |
| I3 Mixed | Separately observable fault and desired new behavior? | Triage owner splits linked scopes and reruns intake with the shared source |
| I4 Unknown | Missing actor, observation, expected behavior or project? | Source owner clarifies the smallest missing fact. Keep urgency unknown and stop dependent work |
| I5 Possible overlap | Similar words without equivalent scope? | Requirements owner retains both records pending #36 semantic review. Continue safe independent work |
| I6 Defect | Observed deviation from a sourced expectation? | Service owner passes actual, expected, environment, frequency, impact, workaround and overrides to #21 |
| I7 Requirement | New outcome or mandatory change? | Product owner passes need, obligation, alternatives, demand, cost and omission risk to #22 |
| I8 Maintenance | Behavior unchanged and scope bounded by a known delta? | Maintainer checks existing evidence via #26, schedules missing checks or records a justified no-op. Unclear impact returns to I4 |

Pass explicit unknowns through the [contract](../templates/capability-contract.md). A failed installer plus a backend request yields I3 → I6 and I7. An expiring mandated API goes I1 → I7 for compliant options. “Failed” alone needs the failing operation and observed output under I4. Two different projects mentioning “timeout” stay separate under I5. A verified ticket link meeting I2 ends the repeat even when specialist analysis would be possible.

Acceptance references · TC-REQ-2001 · TC-REQ-2002 · TC-REQ-2003 · TC-REQ-2004
