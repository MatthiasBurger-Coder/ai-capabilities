# Publish or resume one reviewed pull request

[Story #57](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/57) · [Owning workflow](../WORKFLOW.md)

Authorized finish → locate [binding](task-binding.md) and [reservation](reservations.md). Recheck [permissions](permissions.md), allowed pair, canonical repository and upstream, clean committed state including unexpected files, staged scope, [commit trace](commits.md) and approved full SHA. Hold divergence or a foreign checkout for its owner. Use a neutral reference such as “Refs example/consumer#42” on every target, including main.

| Source and event | Required observation | Integrator action, result and next route |
| --- | --- | --- |
| Ready → publish | Does remote task branch already equal the expected SHA? | Skip matching push, otherwise push only an authorized new or fast-forward task head without force. Verify remote ref. Unknown or failure → checkpoint and re-read |
| Published → PR requested or response lost | Search open and merged PRs by both repository IDs, head branch, SHA, base and task | Reuse the unique match. Create once only after confirmed absence under exclusive ownership. On ambiguous result reconcile before retry. Record URL, task, head and base |
| PR observed → gate result | Exact head, current base, required approvals, CI, applicable Sonar, local [verification](../../ai-assisted-software-lifecycle/references/verification-scope.md) and veto status acceptable? | Failed or unknown → hold with check owner. Changed SHA invalidates previous head qualification. Preserve all resources |
| Eligible → merge requested | Method allowed, current head still exact, merge authority confirmed? | Request approved method without deletion. Queue or auto-merge request stays pending. Disabled automation → retain PR for authorized manual merge |

On each return report last confirmed state, PR, changed resources, outstanding gate, next owner and retained references. Preserve [checkpoint limits](../../ai-assisted-software-lifecycle/references/retry.md). If PR P already names pushed H, resume at P. H2 requires fresh checks. Do not infer completion or request cleanup.

Acceptance references · TC-TECH-5601 · TC-GOV-5602 · TC-GOV-5603
