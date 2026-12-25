# Choosing diagnostic depth

[Story #24](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/24) · [Owning workflow](../WORKFLOW.md)

At a [triage decision](defect-risk.md) or contradictory observation, the incident owner records failure scope, current revision, confidence, elapsed rounds and [remaining budget](budget.md). Select the least depth able to answer the causal question. Severe exposure may enter full investigation directly. Containment follows separate local authority.

| Entry event | Guard and observation | Analyst action, result and next route |
| --- | --- | --- |
| RCA-0 prior case found | Does the [equivalence check](reuse.md) cover version, mechanism and current signature? | Reuse current evidence links if supported. A fix for another release is a lead only → RCA-1 |
| RCA-1 focused reproduction | Is there an authorized, safe discriminator? | Compare current failure and control observations. Gaps → collect or report inconclusive. Competing causes → RCA-2 |
| RCA-2 causal claim | Can an independent reviewer falsify alternatives? | Link countertest IDs. Contradiction invalidates the claim → return to diagnosis with both observations |
| RCA-3 material or unresolved fault | Does the scope require multiple evidence sources? | Execute [five-phase diagnosis](diagnosis.md) within its existing cap. Return its confirmed or inconclusive result |
| RCA-4 systemic escalation | Repeated failures cross boundaries or challenge design? | Refer only the unresolved design question to [R2](../WORKFLOW.md#review-selection). Return recommendation to original gate |

Every shortcut still needs the diagnostic confirmation standard. An identical pinned alias failure with fresh evidence E-test-1/2 and the independent comparison in [I7](diagnosis.md#worked-handoffs) can reuse that confirmed path. Apply the [RCA stop gate](diagnosis.md#stop-gate--loop-breaker) at every exit before routing to R3. An inconclusive exit blocks repair.

Pass [W1](../templates/pilot-record.md#w1-observation-and-decision) unchanged from triage to RCA-3 when risk warrants it. The recorded budget stop holds until authorized resumption. If two repairs across installation paths later fail, use RCA-4 to examine the shared autostart assumption without resetting counters.

Acceptance references · TC-REQ-2401 · TC-REQ-2402 · TC-REQ-2403 · TC-REQ-2404
