# Feature value and delivery burden

[Story #22](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/22) · [Owning workflow](../WORKFLOW.md)

Revision 1. The ai-capabilities owner approved the #22 weights, separate scoring, half-up rounding, unknown handling and obligation precedence in the #17 delivery session. The action grid and examples below are proposals until adopted by the responsible product owner. Never apply them as a consumer grant.

Need received via [I7](intake.md) → product owner identifies the binding outcome and source, then compares doing nothing, a smaller option and the full proposal. Exclude noncompliant choices before ranking. A mandatory migration with high burden requires a compliant staged alternative and a named acceptance owner.

| Rating inputs in order | Weight | Anchor evidence from 1 to 5 |
| --- | --- | --- |
| Business benefit, goal fit, demand, omission risk, reuse, strategic benefit | 25%, 20%, 15%, 20%, 10%, 10% | Cite saved work, goal link, usage, observed harm, caller count and roadmap commitment respectively |
| Effort, architecture complexity, regression, upkeep, dependencies, AI cost, rollback difficulty | 20%, 20%, 20%, 15%, 10%, 10%, 5% | Cite estimates, touched boundaries, affected gates, recurring work, external owners, budget and restoration proof |

For each dimension rate 1 negligible or absent with proof, 2 isolated to one task, 3 material to a team, 4 material across teams, 5 critical to the organization. For cost dimensions use documented local fractions of the applicable allowance, for example ≤10%, ≤25%, ≤50%, ≤100%, above 100%. Record units and assumptions. Missing data stays unknown. Never renormalize. Compute each weighted mean separately, retain raw values and round halves up once for lookup. Test plausible weight changes keeping the total 100%. If uncertainty changes the cell or rounding is disputed, mark provisional and refer to the product owner.

| Value by burden | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| 1 | Defer | Reject | Reject | Reject | Reject |
| 2 | Plan | Experiment | Defer | Reject | Reject |
| 3 | Deliver | Plan | Experiment | Defer | Seek alternatives |
| 4 | Deliver | Deliver | Plan | Experiment | Seek alternatives |
| 5 | Deliver | Deliver | Deliver | Plan | Seek alternatives |

Record proposed disposition, owner, evidence and next review. Delivery still requires selection and authorization. Revisit deferral at the next usage report and rejection on changed obligation. A bounded experiment might allow the product owner one day and five synthetic tasks, requiring four successful completions without regression. Stop at limit, revert on harm and return results for assessment.

**Worked assumptions.** [W1](../templates/pilot-record.md) shows a recovery need, without demand measurements. Assume a representative three-team request for illustration. A TSW rewrite touching all layers scores value (4,4,3,4,4,4) = 3.85, burden (5,5,5,4,4,5,5) = 4.75, seek alternatives. A targeted recovery message scores (4,5,3,4,3,4) = 3.95 and (2,2,2,2,1,1,1) = 1.75, deliver if qualified. Moving ten percentage points from goal fit to demand lowers 3.95 to 3.75 without changing the cell. Inaction leaves manual recovery. For optional CG experience capture, cost alone leaves value unknown. Ask the usage owner for retrieval volume and defer the recommendation.

Acceptance references · TC-REQ-2201 · TC-REQ-2202 · TC-REQ-2203 · TC-RISK-2204
