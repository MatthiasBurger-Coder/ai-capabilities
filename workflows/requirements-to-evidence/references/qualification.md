# Claim qualification and acceptance

[Story #42](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/42) · [Owning workflow](../WORKFLOW.md)

Use the [test matrix](../templates/test-matrix-template.md) and [trace links](trace-links.md) per criterion revision. Record candidate, environment, method, observed result, provenance and limitations. On evidence receipt the verifier checks [reuse eligibility](../../ai-assisted-software-lifecycle/references/reuse.md), required level and [local vetoes](../../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection). Record execution, claim and acceptance as separate fields.

| Check and source | Claim assessment | Authority and next step |
| --- | --- | --- |
| E11 complete old set observed after restart on the referenced fixture | Satisfied for that pin and environment. Equivalent input and intact proof permit a cited reuse decision | Acceptance owner may accept this narrow claim. Deployment remains separate |
| Second required criterion lacks matching live run | Simulation only, live NOT_RUN, unresolved and BLOCKED | Operator supplies authorized result. First claim remains supported |
| Observed mixed generation against old-or-new criterion | FAIL, rejected for this candidate | Return to implementation owner and require new revision and verification |
| Valid technical pass with veto | Technical claim supported, decision blocked | Original gate retains veto until its owner resolves it |

An issue closes only through its applicable acceptance and delivery route. Attach the actual decision, authority, date, scope, exclusions and next action. No response means pending. Send only authorized verified pointers through [optional learning](../../ai-assisted-software-lifecycle/references/learning.md).

Acceptance references · TC-GOV-4201 · TC-GOV-4202 · TC-GOV-4203
