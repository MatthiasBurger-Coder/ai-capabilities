# Hotfix and conflict recovery

[Story #60](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/60) · [Owning workflow](../WORKFLOW.md)

Released defect → incident owner checks [risk](../../ai-assisted-software-lifecycle/references/defect-risk.md), [diagnostic evidence](../../ai-assisted-software-lifecycle/references/diagnosis-depth.md) and [local resolution gate](../../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection). Bind incident, causal regression, approved patch level, operator consent and rollback target. Optional CG lookup failure leaves every local gate intact.

| State and event | Evidence guard | Owner action and next route |
| --- | --- | --- |
| Approved → patch requested | Is the released behavior still affected at fetched main M? | If equivalent patch already exists, cite integrated result and recheck regression. Otherwise cut hotfix/42-restore-check at M |
| Corrected → PR ready | Failure reproduced before, passes after and local approvals current? | Integrator follows [reviewed PR](publication.md) into main. Release owner follows [publication](release.md) for verified patch v1.2.1, then requests reviewed reconciliation into develop |
| Reconciliation → competing changes | Did develop or an active release branch change the same contract? | Hold closure and cleanup, preserve main tag and both tips. Integrator prepares reviewed resolution from current develop, includes both intended behaviors and reruns regression and compatibility checks |
| Resolution accepted → readback | Do both lines and any active release candidate include the verified patch? | Link results to the incident. Recut or update stale release candidate by review and reassess [issue eligibility](delivery-state.md) |

A failed deployment follows release rollback. Verify restored service and explicitly record any reintroduced exposure. Failed reconciliation leaves the issue open even when the main patch is already published.

Acceptance references · TC-TECH-5901 · TC-GOV-5902
