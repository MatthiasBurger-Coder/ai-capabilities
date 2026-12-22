# Optional exchange of verified lessons

[Story #28](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/28) · [Owning workflow](../WORKFLOW.md)

When a decision is revisited, link its [review record](review-profiles.md), [diagnostic IDs](diagnosis.md), local resolution and regression result. Retain the context, constraints, rejected approaches and reasons, observed outcome, recurrence window and invalidating changes. Use the existing consumer record. Do not copy restricted artifacts.

| State and event | Guard and evidence | Authority, action and next route |
| --- | --- | --- |
| Candidate → lesson requested | Confirmed cause and verified resolution with regression result? | Evidence owner distinguishes refuted explanations, hypotheses and verified outcomes. Proposed repair without execution stays a hypothesis |
| Verified → exchange requested | Did the data owner authorize this recipient, purpose, scope and retention? | Deduplicate by origin, revision and finding ID. Share only allowed sanitized references and provenance, else retain locally |
| Retrieved → proposed reuse | Does [equivalence](reuse.md) still hold under current access, candidate and policy? | Cite applicable finding at local gate. Reject stale material, revoke on regression and request fresh proof |

Example a restricted crash log stays in the source project. With CG enabled and permission for a pointer, share only the case ID, verified revision and authorized regression reference. Offline lookup or disabled exchange sends nothing. A stale release match returns to local evidence collection. In every case the same local regression and acceptance requirements apply. An authorized lesson can reduce investigation but confers no execution rights.

Acceptance references · TC-REQ-2801 · TC-REQ-2802 · TC-REQ-2803
