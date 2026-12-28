# Repair handoff and decision checks

Use with [RCA to pull request](WORKFLOW.md). Append to the existing work record and link original decisions. Keep prior reports intact. Use sanitized evidence and immutable source links. Avoid publishing raw credentials, personal data or unreviewed traces.

## Per defect

- Incident, parent, scope, revision, client/build and environment
- RCA run, previous signature comparison, confirmed links or missing evidence, countertest and stop decision
- Resolution profile and pin, independent reviewers, option and challenge IDs, veto disposition, decision owner and rollback
- Change, affected contract, residual risks and open findings

| AC | Cause and evidence IDs | Trigger and observation | Baseline SHA and RED | Candidate SHA and GREEN | Client or service evidence | Reviewer and decision |
| --- | --- | --- | --- | --- | --- | --- |
| … | … | … | … | … | … | … |

## Combined delivery

| Scope | Dependencies and integration result | PR, base and head | CI and quality gate URLs | Outstanding decision, owner and next action |
| --- | --- | --- | --- | --- |
| … | … | … | … | … |

Summarize shared and independent outcomes in the parent. Preserve hierarchy, iteration and unrelated metadata. Include the same evidence links, checks, known gaps and rollback in the PR. Record read-back and the [operator checkpoint](../git-delivery/operator-handoff.md).

## Adoption walkthroughs

These are decision examples for process review. Consumer execution requires separate evidence.

| Given | When | Expected decision |
| --- | --- | --- |
| A browser defect is confirmed and the mobile build is missing for an independent issue | Both are requested in one PR | Advance browser resolution only. Record the mobile artifact owner. Exclude mobile edits from the browser PR. |
| A second RCA run has the same blocking signature | Another repair attempt is requested | Hand off to the operator under the stop gate. Do not retry the repair. |
| Two reviewers agree and the third disputes the causal link | Reconciliation ends without agreement | Keep the decision open. No production edit. |
| A regression fails because its fixture cannot authenticate | The expected defect affects a valid session | Correct the fixture and repeat the baseline before implementing. |
| Two branches passed separately | The combined client loses a saved selection on tab return | Hold combined publication and investigate the interaction. |
| A PR response was lost | The matching PR exists | Resume that PR and verify its current head. |
| CI passed for A and the PR now points to B | Sonar is missing for B | Withhold recommendation. Obtain applicable checks for B. |
| All required checks and approvals match the current candidate | The request ends at a verified PR | Recommend merge and hand off without merging or closing issues. |
