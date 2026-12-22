# Defect risk and response

[Story #21](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21) · [Owning workflow](../WORKFLOW.md)

Revision 1. The ai-capabilities owner approved the product bands, higher-urgency rule, unknown treatment and mandatory precedence in the #17 delivery session. The following anchor examples, secondary normalization and review intervals are adaptation proposals. Record the applicable policy revision and actual approver before using them to qualify a consumer priority.

## Triage transition

Deviation received via [I6](intake.md) → check binding obligations, credible security impact and irreversible loss **before scoring**. Immediately notify the accountable service, security or data owner on any override. Record reason and containment authority. Preserve unknown likelihood even on escalation. Without an override, request missing evidence and withhold the affected score. Never infer low risk.

Record likelihood L as affected attempts divided by comparable opportunities over a named period with sample size. Example anchors 1 through 5 are up to 1%, over 1 through 5%, over 5 through 20%, over 20 through 50%, and above 50%. Unrepresentative samples remain unknown. Impact I increases from cosmetic, through recoverable inconvenience, blocked task with workaround, service interruption without workaround, to permanent loss or critical harm. Cite the observed consequence and affected population.

| L × I | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | 2 | 3 | 4 | 5 |
| 2 | 2 | 4 | 6 | 8 | 10 |
| 3 | 3 | 6 | 9 | 12 | 15 |
| 4 | 4 | 8 | 12 | 16 | 20 |
| 5 | 5 | 10 | 15 | 20 | 25 |

| Score | Disposition and decision authority | Latest proposed review, relative to decision |
| --- | --- | --- |
| 1–4 | Service owner monitors or accepts residual harm explicitly | 30 days or next recurrence |
| 5–9 | Maintenance owner plans mitigation and records priority | 14 days or workaround failure |
| 10–15 | Incident owner starts prompt investigation | Within one day or scope growth |
| 16–25 | Escalate immediately to accountable incident lead | Now and after containment |

Record actual due date, evidence, expiry and next owner. Escalate earlier on new exposure or mandatory duty. After diagnosis recompute affected inputs, retain old and new bands and compare expected residual harm without change against repair cost, regression and recovery risk. Only the risk owner may time-limit acceptance. A score grants no repair rights.

## Ambiguity and probes

For ambiguous signals rate functional impact, recurrence, security, integrity, exposure and lack of workaround on 1–5 with evidence. Use the impact and likelihood anchors above for the first two. For harm dimensions use none, limited, material, major and critical. For exposure use isolated, minority, segment, majority and all. Workaround ranges from immediate through simple, costly and unreliable to unavailable. Apply weights 25/20/20/15/10/10 percent. A missing exposure blocks the weighted result without redistribution. Convert weighted mean W to 1–25 by rounding 6W−5 half up. Retain both results and choose higher urgency, never add them. Mandatory security response survives even a weighted 1.

FR-002 r1 A gives 2×1 = 2 for cosmetic output, monitor without automatic full diagnosis. [TC-FR-002-B](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21) requests recurrence evidence. C escalates rare permanent loss immediately. Check 1×4/1×5, 3×3/2×5 and 3×5/4×4 at the three boundaries. The last pair moves 15 to 16. For [W1](../templates/pilot-record.md#w1-observation-and-decision), reuse the supplied context for #24. Four failed installs in ten with no workaround would give 4×4. That sample is illustrative. Actual recurrence remains unknown.

Acceptance references · TC-FR-002-A · TC-FR-002-B · TC-FR-002-C · TC-REQ-2104 · TC-RISK-2105 · TC-RISK-2106 · TC-RISK-2107
