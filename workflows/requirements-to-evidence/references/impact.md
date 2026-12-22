# Reassessment after a requirement change

[Story #41](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/41) · [Owning workflow](../WORKFLOW.md)

On requirement.changed compare the old and new [identity](identity.md), obligation, authority and oracle. Follow [trace links](trace-links.md) through contracts, users, criteria, stories, tests, environments and grants. Record the earliest invalidated guard, affected and independent IDs, reason and delta source. The requirements owner sends the impact set to [reuse](../../ai-assisted-software-lifecycle/references/reuse.md) and links its exact decision revision and rationale before returning results to qualification.

| Revision event | Earliest return and propagation | Retained evidence and next owner |
| --- | --- | --- |
| Correct a spelling error without changing behavior | Documentation reconciliation. Same units, workload, threshold and actors | Cite unchanged oracle and prior result at reuse review. Document owner checks rendering |
| Proposed boundary changes from 16 to 15 | Risk assessment. Operators, FR-002 disposition, #21, #24, 3×5 action test and affected approvals reopen | Retain historical 15 calculation. Unknown likelihood rule is independent. Ask policy owner for the new threshold decision |
| Consumer revokes write permission | Authorization guard. E11 technical scope unchanged. Example reuse decision U2 r2 rejects the expired approval | Grant owner must renew before a write. No automatic qualification |

A missing consumer link or unknown dependency expands the uncertain scope. Stop unsupported reuse and have the contract owner reconstruct coverage. Preserve history and rerun only where eligibility fails or local rules require it.

Acceptance references · TC-REQ-4101 · TC-REQ-4102 · TC-REQ-4103
