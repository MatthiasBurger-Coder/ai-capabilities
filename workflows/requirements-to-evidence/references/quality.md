# Quality findings before readiness

[Story #35](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/35) · [Owning workflow](../WORKFLOW.md)

Draft revised → analyst checks identifiers, references, units, missing fields, conflicting bounds and examples first. For remaining material uncertainty, check necessity against the need, clarity with a counterexample, single independently testable obligation, feasibility on the target path, consistency with other rules and measurable acceptance. Use [existing review selection](../../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection) only for unresolved questions.

Record finding ID, revision, source, affected criterion, observation, severity, owner and evidence required to close. Missing or contradictory oracles block that criterion through [clarification](clarification-and-conflict-resolution.md). Editorial wording with an unchanged oracle is advisory. On resolution recheck the finding before recording readiness.

| Finding and source | Criterion and decision |
| --- | --- |
| Q1, user request “fast” r1 | Startup AC1 blocked. Performance owner must identify workload, unit and bound |
| Q2, analyst proposal r2 | “Within two seconds” without a decision source remains blocked even if measurable |
| Q3, illustrative owner decision D3 r3 | For dataset A, 20 concurrent users, 100 requests, maximum response time 2 s measured at client receipt. AC1 ready for test design if D3 is authorized. Missing response fails. No execution inferred |

The [cross-project proposal](elicitation.md) remains independent of illustrative D3. A maximum and a percentile are different obligations.

Acceptance references · TC-REQ-3501 · TC-REQ-3502
