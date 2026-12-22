# Bidirectional trace and evidence pointers

[Story #40](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/40) · [Owning workflow](../WORKFLOW.md)

Extend the [trace](../templates/requirement-trace-template.md) by relationships to the [matrix](../templates/test-matrix-template.md). Store each fact with its owner. A link records source key and revision, relationship, destination key and revision, locator and owner. Resolve incoming links by the destination key. An issue may contain its entire bounded trace. Multiple stories link the same criterion through the [slice map](slices.md).

| Source chain to follow in either direction | Delivery and verification boundary |
| --- | --- |
| [#17](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/17) accountability → [NEED-01](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43) → GR-001 r1 → AC-GR-001-A/B → [CAP-06 #12](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/12) → TC-GR-001-A/B | [F1](../../ai-assisted-software-lifecycle/references/review-profiles.md) design f7cae35. Gate execution, environment and acceptance absent |
| TC-FR-002-B → [SDLC-03 #21](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21) → AC-FR-002-B → FR-002 r1 → NEED-02 → #17 necessity | [Unknown likelihood rule](../../ai-assisted-software-lifecycle/references/defect-risk.md) 2b464371. Missing consumer classification, candidate, environment and approval |
| [REQ-1103](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/11) → AC-REQ-1103 → TC-REQ-1103 → [fixture result E11](../../ai-assisted-software-lifecycle/templates/activation-record.md#tsw-fixture-record) | TSW 057ec923 on native Linux, lock and actual result at E11. No production authorization |

Link received → trace owner resolves both endpoints and revisions. Orphan TC-X returns to QA. An r1 threshold pass stays accessible but cannot prove r2. Planned design, blocked execution, failed observation, passed observation and authorized acceptance remain distinct. Pass E11 as a pointer only through #41 impact → #26 reuse → #42 qualification, retaining its original scope. If acceptance is absent record the decision owner, never infer approval from a valid link.

Acceptance references · TC-REQ-4001 · TC-REQ-4002 · TC-REQ-4003
