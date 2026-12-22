# Merge verification and issue disposition

[Story #58](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/58) · [Owning workflow](../WORKFLOW.md)

On a [finish checkpoint](publication.md), the integrator reads the hosting service again. Match repository, PR, source and target refs, reviewed head, approved base context, actual merged state, resulting SHA and its presence on the target. For squash or rebase use [source mapping](commits.md) and integrated content checks. An absent branch or closed PR alone proves no merge.

| Source and event | Guard and authority | Result and recovery |
| --- | --- | --- |
| Open → queue or auto-merge accepted | No confirmed merge | Pending. Report PR and retained checkout, keep issue open |
| Open → rejected or closed unmerged | No target result | Retain work for revision. Abandoned work or unpromoted spike requires explicit owner disposition and preservation evidence |
| Merged → develop result verified | Integrator confirms reviewed change at target | Integrated. Await release by default. Allow integration-only exit solely with explicit policy and [qualified scope](../../requirements-to-evidence/references/qualification.md) |
| Integrated → release evidence received | Release owner verifies manifest inclusion, exact main result, checks, publication and develop reconciliation | Verified for included accepted scope only. Partial release leaves other tasks open |
| Verified → authorized close request | Issue owner matches exact bound task, acceptance and close grant | Read state first, close if eligible and open, verify CLOSED remotely. Repeat returns prior closure. Never update parent or siblings |
| Pending closure → denied or uncertain effect | Re-read authoritative issue and grant | Retain refs and checkpoint, resume missing step only. Premature closure goes to owner for authorized reopening or correction |

Example P1 enters queue, merges to develop D and waits. P2 publishes M, P3 reconciles D2. Once all three are verified and the issue is covered, two close requests produce one transition. Missing project fields are reported separately. Use the authorized issue record when sufficient, otherwise hold the required field for its owner. Operator summary includes last confirmed SHA, PR, outstanding release or approval, retained resources and resumption owner.

Acceptance references · TC-GOV-5701 · TC-GOV-5702 · TC-GOV-5703
