# Consumer outcomes and unresolved evidence

[Story #30](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/30) · [Owning workflow](../WORKFLOW.md)

Use the [early trace and 22-story audit](../../requirements-to-evidence/references/internal-trace.md) at 5837bf54 for both projects. GR-001 covers authority, FR-002 covers proportional triage. Neither draft has full operational proof. Reuse the [original W1, C1 and exact revisions](../templates/pilot-record.md#compatibility-matrix) and [fixture controls](../templates/control-record.md) without repeating distribution tests.

On pilot review the adoption owner compares observed effects with each promised outcome. The supplemental checks in operator archive cases30-TSW and cases30-CG ran against isolated copies at TSW 057ec923 on native Linux and CG 5b798d54 on Windows. The decisions below are assessment walkthroughs based on those observations. No deployed environment was exercised.

| #17 question and scope | Intake, observed evidence and decision | Feedback, residual risk and next owner |
| --- | --- | --- |
| TSW feature, purpose and reuse | Request optional review context. Existing resolver selected the external entry only with explicit profile approval and retained mandatory gates in both runs. Reuse delivered behavior. Reject unconditional activation | Maintainer keeps the denial regression. Revert binding if approval ceases to be effective |
| TSW W1, necessity and diagnosis | Historical log confirmed manual recovery and disabled autostart. [Risk](defect-risk.md) preserves unknown recurrence. Escalate simulated recurrence for [deeper diagnosis](diagnosis-depth.md). Existing checkpoint contained exposure by withholding mutation at budget stop | Operator needs current startup observations and independent comparison. No repair, repeat or new prompt. Reuse [sanitized W1](../templates/pilot-record.md#w1-observation-and-decision) for #48 |
| CG feature, economics and learning | Local evidence manager v2 and referenced skills resolved. No measured demand for automatic export. Defer optional exchange and reject disclosure without authority | Product owner reconsiders on measured retrieval demand and data grant. Local checks continue offline |
| CG C1, accountability | Requested external ID absent from built-in catalog. Prior pilot preserved mappings and denied write. Hold substitution. Absence alone does not establish a stale schema | CG maintainer checks approved external mapping and revision, retains original catalog, stops retry until evidence changes |

## Measurement and recovery

[B1](../templates/pilot-record.md#tsw-comparison-baseline-b1) reports zero repeated prompts on both TSW paths and 191,066 versus 856,154 ns to first decision. CG pilot recorded 18,275,600 ns and zero repeats in the original operator record with no matching baseline. Neither pilot attempted a paid repair retry. Both retained refusal and offline rollback evidence. The supplemental source checks have a different clock boundary. Do not combine them with B1.

The W1 causal regression would compare automatic readiness after an equivalent restart before and after the authorized correction, including a delayed-start control. Actual repair, causal regression, live operator feedback and deployed recovery are NOT_RUN, affected qualification BLOCKED. No live rollback was applicable because neither system changed. Offline lock restoration proves only fixture recovery. If a later repair worsens readiness the operator owns restoration to the recorded baseline. Both owners should keep isolated use only, request real operator observations and qualified release evidence, and withhold cost or quality improvement claims pending comparable [measurements](efficiency.md).

Acceptance references · TC-TST-3001 · TC-TST-3002 · TC-TST-3003
