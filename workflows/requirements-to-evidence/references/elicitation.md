# Elicitation at the decision boundary

[Story #34](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/34) · [Owning workflow](../WORKFLOW.md)

Request received → inspect attributed source and existing [trace fields](../templates/requirement-trace-template.md) → analyst separates observation from inference → propose one observable outcome per obligation. Record actor, trigger, expected effect, exceptions, constraints, exclusions, acceptance owner and source revision. If two plausible answers change a guard, ask the source owner for a distinguishing example through [clarification](clarification-and-conflict-resolution.md). Keep unrelated decisions moving. On a sourced answer revise the affected criterion and return it for review.

**Issue-only functional example.** Operator report O1 describes a silent installer exit. When setup cannot read its configuration, setup shall display “Configuration unavailable” with the recovery step “Check read access”. The operator must see the reason without secrets, even if diagnostics are disabled. Exclude permission changes, retries and installation. The product owner confirms wording. Until then label the text proposed and check the independent no-secret rule against the supplied policy.

**Cross-project quality example.** Both teams ask for faster startup. Propose a p95 of at most two seconds from request receipt to ready signal over 100 cold starts per consumer with fixed dataset and hardware profile. Count failures separately and withhold a pass if success coverage is undefined. No common limit was supplied. Ask each performance owner which workload and deadline govern release. Keep the target provisional, collect authorized baseline observations and continue the independent error-message work.

Acceptance references · TC-REQ-3401 · TC-REQ-3402
