# Requirements coverage and open decisions

[Story #32](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/32) · [Owning workflow](../WORKFLOW.md)

Reconcile the [published assessment and pinned A/T/C paths](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/32#issuecomment-7948260489) with the [lifecycle map](../../ai-assisted-software-lifecycle/references/lifecycle-map.md) at 4125d67a. Incoming assessment → map published → compare the same decision and scope → requirements maintainer retains the following assignments. If a local rule changes, reopen that row against the new source before adoption.

| Coverage and source | Decision and next owner |
| --- | --- |
| Covered, AC 1f87a0fe A1–A5 | Reuse [criterion revisions](../templates/requirement-trace-template.md), [test matrix](../templates/test-matrix-template.md) and [selection](../../agile-work-management/WORKFLOW.md). Selection does not qualify evidence |
| Extend, A2/A3 | #33 owns stable identity. #41 owns selective impact after a change |
| Missing in these 19 files, A1–A9, T1–T6, C1–C4 | Event deduplication cannot decide semantic equivalence. #36 owns comparing obligations. No repository-wide absence inferred |
| Local only, TSW a420710d T2–T5 and CG 5d46c614 C1–C4 | TSW retains readiness and completion matrix. CG retains independent claims and delivered path checks. Consumer owners resolve vetoes |

[Draft #43 r1](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43) remains the initial trace. For NEED-02 → FR-002 use the published A3/A4 supplement above as the #21 trace. The triage owner needs a route before deep investigation. AC/TC-FR-002-A covers 2×1 without override, B preserves unknown likelihood and C escalates irreversible loss. Boundary probes are 4/5, 9/10 and 15/16. #21 resolves Q-21-1 and Q-21-2 on anchors, actions and missing weights. No approved consumer thresholds or observed route yet. Keep all three operational checks NOT_RUN and refer classification evidence to #42.

Acceptance references · TC-DOC-3201 · TC-DOC-3202
