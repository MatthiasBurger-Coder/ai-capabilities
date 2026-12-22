# Permission and retention preflight

[Story #56](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/56) · [Owning workflow](../WORKFLOW.md)

Use the [branch plan](branch-plan.md) as the allowed pair list, narrowed by [actual project policy](repository-profiles.md). On plan, publication or policy change, compare the proposed operation with current rulesets, protected branches, required reviews, status contexts and producers, queue, allowed merge methods, auto-merge, branch deletion and bypass grants. Record observations with time and actor separately from proposed changes and explicit grants.

| Pending action | Minimum authority and proof | Allowed result or recovery owner |
| --- | --- | --- |
| Observe | Reader with repository and policy visibility | Snapshot. Unknown field → administrator, hold affected effect |
| Push or open PR | Task writer for that head, separately PR author for allowed pair | Exact head published or PR recorded. Reject direct pushes to main/develop and wrong pairs before publication |
| Merge | Authorized integrator, fresh approvals and CI on eligible head under allowed strategy | Verify actual target result. Bypass capability supplies no waiver |
| Close issue | Issue writer with task disposition authority and acceptance evidence | Verify closed state or retain open checkpoint |
| Tag or publish | Release authority for exact verified commit and version | Verify tag and publication separately |
| Delete | Ref or worktree owner with explicit cleanup scope, expected identity and retained recovery evidence | Remove only verified disposable resources. Mismatch → stop |

If automatic head deletion could remove the release source before reconciliation, the release owner must approve and verify a durable replacement ref at the same commit before merge, or block the route. An inaccessible ruleset is unknown even with a write token. Route proposed setting changes to the administrator as independent work. No settings are changed by this process.

Acceptance references · TC-GOV-6101 · TC-GOV-6102
