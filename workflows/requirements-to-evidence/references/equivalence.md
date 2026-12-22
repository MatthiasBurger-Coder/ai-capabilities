# Semantic comparison and canonical links

[Story #36](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/36) · [Owning workflow](../WORKFLOW.md)

On an [intake referral](../../ai-assisted-software-lifecycle/references/intake.md), compare both original revisions side by side. Record scope, actor, trigger, preconditions, observable effects, exceptions, constraints, authority and continued applicability. Only the decision owner can approve equivalence. Retain unresolved pairs separately under [conflict resolution](clarification-and-conflict-resolution.md).

| Evidence pair, illustrative revisions | Finding and next route |
| --- | --- |
| A@1 repeated by the same source with identical scope | Reference A@1 and retain the repeat event |
| A@1 “show operator the cause on failure” and B@2 “on failure tell the operator why” | With identical exceptions and authority propose A@1 as canonical. After owner D approves, return B@2 → A@1, project P, policy P1, expiry and decision D to intake |
| C@1 adds notification to A@1 | Link common display obligation, retain notification separately |
| D@1 disclose reason and E@1 suppress reason on the same error | Hold affected message. Ask policy owner whether a sanitized reason satisfies both, otherwise retain objection |
| Projects P and Q both say “retain logs” under P30 and Q7 | Mandatory 30-day and seven-day periods are distinct. Link both policies, ask data owner to partition records or resolve shared scope before merging |

A changed source, policy or scope reopens comparison. Never delete original requests, turn similarity into a duplicate closure or apply a project-specific decision elsewhere.

Acceptance references · TC-REQ-3601 · TC-REQ-3602 · TC-REQ-3603
