# Retry checkpoints and stop conditions

[Story #27](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/27) · [Owning workflow](../WORKFLOW.md)

Before a repeated action compare scope, candidate, hypothesis, planned effect, previous failure and evidence IDs against the visited path. Preserve [review selection](../WORKFLOW.md#review-selection), [diagnostic limits](diagnosis.md) and tighter local caps. Where unspecified propose at most two rounds each for analysis, repair and review. Count delegated attempts and re-entry against the same [ledger](budget.md).

| State and event | Guard and evidence | Coordinator action and next route |
| --- | --- | --- |
| Failed → retry requested | New evidence or materially different testable hypothesis? | Repeating the same correction without either, or A → B → A without progress, stops at the original failure link |
| Changed → resume requested | Valid checkpoint, same scope, authority, allowance, remaining round and applicable local approvals? | Reconcile uncertain effects first. Keep vetoes active. Reserve atomically then run only the affected step or retain stop |
| Running → observation | Did the effect and charge settle? | Record progress and remaining counters. Unknown usage or exhausted allowance → no further dispatch, refer to budget owner |

Checkpoint fields are event and attempt IDs, last verified state, effects still uncertain, failure link, reason, next distinguishing observation, veto owner, grant, remaining rounds, ledger ID, balance and resumption owner. A missing checkpoint requires reconstruction from observations.

Example failed repair P1 followed by identical P1 stops for a trace distinguishing two causes. A new trace allows one remaining retry only after the veto owner resolves the objection. With 200 of 300 held, another 200 cannot start. [Consumer evidence](../templates/control-record.md#worked-control-record-for-cap-08) shows the refused retry, later settlement, zero balance and separate missing-meter hold.

Acceptance references · TC-GOV-2701 · TC-GOV-2702 · TC-GOV-2703
