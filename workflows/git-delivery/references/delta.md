# Minimal Git context for impact review

[Story #62](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/62) · [Owning workflow](../WORKFLOW.md)

On a review request pin repository, task, source and target SHAs and their merge base. The integration owner starts with status, changed names, rename pairs, manifest changes and governing policy. Load only relevant hunks and consumer references under the [budget](../../ai-assisted-software-lifecycle/references/budget.md). Record exclusions and why they cannot affect the guard.

| Source and event | Evidence guard | Result and next route |
| --- | --- | --- |
| Unknown delta → compare | Common ancestor and relevant objects available? | Missing shallow history → request authorized fetch or block, never claim an empty diff |
| Scoped → inspect | Rename, dependency, generated input or shared contract changed? | Include old and new paths, callers and both dependency versions. Refer affected scope to [impact](../../requirements-to-evidence/references/impact.md) |
| Compared → rebase, base movement or conflict | Does the prior comparison still describe both tips? | Invalidate stale comparison, preserve conflicting hunks and request integration owner resolution. Recompute before [reuse](../../ai-assisted-software-lifecycle/references/reuse.md) |

Example [724abd7 to 6dcbc9b](https://github.com/MatthiasBurger-Coder/ai-capabilities/compare/724abd7...6dcbc9b) adds a contract and workflow link. Include both despite the docs label. In a separate wording-only example A→B changes one Readme heading without inbound anchors. Verify links and cite unchanged public API tests without loading source histories. Estimated context 300 versus 1,200 tokens for full review is illustrative. [B1](../../ai-assisted-software-lifecycle/references/efficiency.md) has no comparable meter. Actual savings unknown.

Acceptance references · TC-REQ-6201 · TC-GOV-6202
