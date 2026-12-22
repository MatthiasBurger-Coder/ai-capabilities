# Internal coverage and revision audit

[Story #43](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43) · [Owning workflow](../WORKFLOW.md)

Resolve [#17](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/17) questions through the original story and its tagged criteria. These links extend the [initial drafts](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43). The [trace rules](trace-links.md) govern both directions. Reconcile this inventory on a changed source, follow [impact](impact.md), then send evidence for [qualification](qualification.md). A closed definition story cannot convert a design into an executed check.

| Story | Question | Evidence or gap | Scope |
| --- | --- | --- | --- |
| [#7](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7) | Reuse | [Audit](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7#issuecomment-7946602691) | Static inventory |
| [#8](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/8) | Accountability | [Ownership](../../ai-assisted-software-lifecycle/references/capability-ownership.md) | Definition or walkthrough only |
| [#9](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/9) | Traceability | [Contract](../../ai-assisted-software-lifecycle/templates/capability-contract.md) | Definition or walkthrough only |
| [#10](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/10) | Reuse | [Catalog](../../ai-assisted-software-lifecycle/references/capability-catalog.md) | Definition or walkthrough only |
| [#11](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/11) | Reuse | [Activation](../../ai-assisted-software-lifecycle/templates/activation-record.md) | Scoped fixture evidence |
| [#12](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/12) | Review | [Review](../../ai-assisted-software-lifecycle/references/review-profiles.md) | Definition or walkthrough only |
| [#13](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/13) | Diagnosis | [Diagnosis](../../ai-assisted-software-lifecycle/references/diagnosis.md) | Definition or walkthrough only |
| [#14](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/14) | Accountability | [Guards](../../ai-assisted-software-lifecycle/templates/control-record.md) | Scoped fixture evidence |
| [#15](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/15) | Delivery | [Pilot](../../ai-assisted-software-lifecycle/templates/pilot-record.md) | Scoped fixture evidence |
| [#16](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/16) | Reuse | [Compatibility](../../ai-assisted-software-lifecycle/templates/pilot-record.md#compatibility-matrix) | Scoped fixture evidence |
| [#19](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/19) | Delivery | [Lifecycle coverage and feedback](../../ai-assisted-software-lifecycle/references/lifecycle-map.md) | Definition or walkthrough only |
| [#20](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/20) | Purpose | [Work classification before review](../../ai-assisted-software-lifecycle/references/intake.md) | Definition or walkthrough only |
| [#21](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21) | Necessity | [Defect risk and response](../../ai-assisted-software-lifecycle/references/defect-risk.md) | Definition or walkthrough only |
| [#22](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/22) | Necessity | [Feature value and delivery burden](../../ai-assisted-software-lifecycle/references/option-assessment.md) | Definition or walkthrough only |
| [#23](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/23) | Economics | [Cumulative budget and reservation ledger](../../ai-assisted-software-lifecycle/references/budget.md) | Definition or walkthrough only |
| [#24](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/24) | Diagnosis | [Choosing diagnostic depth](../../ai-assisted-software-lifecycle/references/diagnosis-depth.md) | Definition or walkthrough only |
| [#25](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/25) | Review | [Risk inputs and verification coverage](../../ai-assisted-software-lifecycle/references/verification-scope.md) | Definition or walkthrough only |
| [#26](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/26) | Reuse | [Evidence equivalence and selective reruns](../../ai-assisted-software-lifecycle/references/reuse.md) | Definition or walkthrough only |
| [#27](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/27) | Accountability | [Retry checkpoints and stop conditions](../../ai-assisted-software-lifecycle/references/retry.md) | Definition or walkthrough only |
| [#28](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/28) | Learning | [Optional exchange of verified lessons](../../ai-assisted-software-lifecycle/references/learning.md) | Definition or walkthrough only |
| [#29](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/29) | Economics | [Comparable outcome measurements](../../ai-assisted-software-lifecycle/references/efficiency.md) | Definition or walkthrough only |
| [#30](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/30) | Delivery | [Consumer outcomes](../../ai-assisted-software-lifecycle/references/consumer-outcomes.md) | Isolated W1 and C1 evidence, live comparison pending |

## Case revisions for validation

- NEED-01 → GR-001 r1 → CAP-06 → AC/TC-GR-001-A and B. Challenge the assumption that consensus is enough. Draft trace r2 adds F1 at f7cae35, where an operator veto blocks the candidate and resolution returns to the original gate. No actual local gate decision supplied. Both operational checks remain NOT_RUN with the consumer gate owner.
- NEED-02 → FR-002 r1 → SDLC-03 → AC/TC-FR-002-A/B/C. Challenge the assumption that all band neighbors can be generated by integer factors. Trace r2 links 2b464371 and [reachable examples](example-mapping.md). The AC product bands are authorized for reference decisions. Consumer policy approval and observed routing remain open. A hypothetical change from 16 to 15 reopens the 3×5 disposition, leaving unknown likelihood B independent. Keep operational status NOT_RUN.
- For #30 use these draft references for [W1 and C1](../../ai-assisted-software-lifecycle/templates/pilot-record.md#compatibility-matrix) before assessing feature and incident decisions. Their real fixture refusals establish neither draft's full execution. A cross-project intervention requires separate consumer approvals.

The review reused the 19-file assessment, original issue criteria and existing pilot observations. Effort here covers 22 linked entries. [B1 measures](../../ai-assisted-software-lifecycle/references/efficiency.md) cannot establish authoring cost or savings. Maintainers retain adoption decisions.

Acceptance references · TC-TST-4301 · TC-TST-4302 · TC-TST-4303
