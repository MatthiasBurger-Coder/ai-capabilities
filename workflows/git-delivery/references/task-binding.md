# Binding a task to its checkout

[Story #53](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/53) · [Owning workflow](../WORKFLOW.md)

Apply [issue fields](../../requirements-to-evidence/references/issue-dictionary.md), [planning decisions](../../agile-work-management/WORKFLOW.md) and [review findings](../../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection). Bind immutable repository and issue IDs, task key and scope revision to one reservation generation, owner, canonical worktree, branch and base SHA. Link criteria, risk and dependency records by ID.

| Source and event | Guard and observation | Coordinator action, result and next step |
| --- | --- | --- |
| Intake → workflow requested | Unique scope, satisfied local readiness, no blocking veto? | Ambiguous split or missing authority → hold for product or gate owner. Otherwise use [reservation](reservations.md) before [checkout](worktree.md) |
| Bound → authoring requested | Match root, owner, active generation, allowed branch and HEAD against approved plan | Create only the scoped workflow record inside the verified worktree. Read back references before dispatch. Mismatch → freeze writes |
| Interrupted → same task resumed | Does the original binding still match, with no competing edits? | Reuse existing checkout and issue, fill only absent fields and verify. Divergence → integration owner reconciliation |

Example issue 42, REQ-01 r1 and AC1 use R42 at D. If interruption leaves only the issue link, recheck R42 and D, then attach AC1 and revision. A different repository's issue 42 cannot resume it. Workflow publication stays subject to [local restrictions](repository-profiles.md).

Acceptance references · TC-REQ-5301 · TC-REQ-5302
