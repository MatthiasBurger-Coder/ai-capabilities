# Safe cleanup and orphan reporting

[Story #61](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/61) · [Owning workflow](../WORKFLOW.md)

Begin outside the linked checkout. Require verified [disposition](delivery-state.md), all necessary merges, release reconciliation, retained evidence, exclusive cleanup authority and no active users or outstanding dependent PRs. An abandoned spike needs its explicit disposition and preservation decision. Never remove the primary checkout, main, develop, shared or locked worktrees.

Before every step recheck canonical repository and remote, owner generation, approved literal path under the task root, expected branch tip, HEAD, registrations and preservation. Check staged and unstaged changes, untracked and ignored files, stashes, pending operations, unsaved editor work and unique unpushed commits. Unknown ownership, changed leases or unpreserved data stop cleanup. Ask the owner to retain or commit work and issue a new verified disposition. Never force cleanup.

| State and event | Guard and authority | Result and next route |
| --- | --- | --- |
| Eligible → remove remote task ref | Authorized maintainer uses a conditional deletion bound atomically to expected head H, not a check followed by blind deletion | Verify exact ref absent remotely. If unsupported or advanced, retain everything. Server deletion requires independent merge and ownership proof |
| Remote absent → remove worktree | Recheck safety outside target, exact registration and clean contents | Ordinary Git worktree removal only. Verify filesystem absence and registry independently. Unexpected missing path with stale registration → report |
| Deregistered → remove local branch | Confirm no other registration, tip H and preserved integration | Request safe merged-branch deletion under exclusive ownership. Verify local ref absent. Squash ancestry refusal → retain for manual review |
| Interrupted → resume | Read back remote, path, registry and local ref before effects | Record completed steps and perform only remaining safe steps. Report changed state to owner with retained locations |

A server-deleted merged branch skips the remote operation after proof. A new ignored file blocks removal. An unclaimed registration appears in the [operator handoff](../operator-handoff.md) with last observed tip and owner gap. Orphan detection is report-only. Only complete verified absence releases the cleanup reservation.

Acceptance references · TC-GOV-6001 · TC-GOV-6002 · TC-GOV-6003
