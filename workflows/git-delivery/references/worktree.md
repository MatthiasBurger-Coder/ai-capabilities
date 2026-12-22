# Isolated checkout and partial recovery

[Story #52](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/52) · [Owning workflow](../WORKFLOW.md)

Use the [branch plan](branch-plan.md), [policy preflight](permissions.md) and [handoff](../../ai-assisted-software-lifecycle/templates/capability-contract.md). A live checkout requires an active exclusive reservation covering repository, task, owner, canonical path, branch and base SHA. Revalidate it immediately before creation.

| State and event | Guard and evidence | Workspace owner action, result and recovery |
| --- | --- | --- |
| Reserved → start | Fetch succeeded, exact base still current, sibling inside approved root? | Resolve existing ancestors and reject symlink escapes, aliases and case collisions. Pass paths with spaces as a single literal argument. Failed fetch → hold without checkout |
| Validated → allocate | Check filesystem, local/remote refs and full worktree registry including locks | Create a task branch at the pinned base in the free sibling. Existing matching binding → verify and resume. Foreign, stale or locked → preserve and refer to workspace owner |
| Created → verify | Does the registry match path, ref, owner and HEAD, with original checkout intact? | Record binding and return ready. On mismatch or partial creation retain branch and path inventory, block dispatch and refer to cleanup owner. Never force checkout, prune or delete on start |

Reservation fixture R42 grants owner A the free sibling `../repo-worktrees/feature-42-rca-skill` for issue 42 at fetched D. Expected evidence is one registration, HEAD D, owner A, matching branch and unchanged primary edits. An existing unowned directory or expired R42 blocks creation even if the ref is free. This contract example leaves arbitration to #54 and disposal to #61.

Acceptance references · TC-TECH-5201 · TC-GOV-5202
