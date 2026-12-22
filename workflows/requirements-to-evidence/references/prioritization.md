# Priority decisions from assessed scope

[Story #37](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/37) · [Owning workflow](../WORKFLOW.md)

On refinement, use [quality findings](quality.md) and [equivalence decisions](equivalence.md) to identify the current independent obligation. Apply [intake](../../ai-assisted-software-lifecycle/references/intake.md) and link the selected [defect](../../ai-assisted-software-lifecycle/references/defect-risk.md) or [feature](../../ai-assisted-software-lifecycle/references/option-assessment.md) decision. Split mixed scope. Record matrix revision, approved bands, unknown treatment, authority, alternatives, cost basis, disposition and next trigger in the [trace](../templates/requirement-trace-template.md).

| Source and event | Evidence guard | Product or risk owner decision and next route |
| --- | --- | --- |
| FR-002 r1 → cosmetic example | AC owner approved product bands r1, supported L2/I1, no override | Use monitor outcome for this design case. Reopen on recurrence. No consumer acceptance inferred |
| Binding migration → expensive rewrite | Mandate D1 allows staged compatibility. Illustrative approved alternative D2 retains old readers during migration, estimated two adapter weeks versus eight rewrite weeks | Schedule compliant slice through planning if D1 and D2 confirmed. Otherwise refer to obligation owner, retain duty |
| Optional convenience → low expected benefit | Existing workaround and missing demand report | Defer pending next usage report from product owner. Keep visible and reassess on delivery or at next planning review |
| Proposed option → threshold disputed | No owner approval for action grid, missing exposure or unconfirmed rounding | Leave priority provisional. Request policy decision or missing evidence and continue unrelated slices |

A technical score never supplies permission to discard a binding outcome. Record who can change the decision and preserve superseded estimates.

Acceptance references · TC-REQ-3701 · TC-REQ-3702 · TC-REQ-3703
