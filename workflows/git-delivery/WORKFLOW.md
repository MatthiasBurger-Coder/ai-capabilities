# Git delivery and recovery

Use for the [lifecycle](../ai-assisted-software-lifecycle/WORKFLOW.md) delivery boundary selected by [agile planning](../agile-work-management/WORKFLOW.md). These are adoption rules. They do not install commands or change current repository settings.

Apply the [shared transition model](../ai-assisted-software-lifecycle/references/transition-model.md) to each task, PR, release, closure and cleanup separately. Keep the durable checkpoint in the [work record](../ai-assisted-software-lifecycle/templates/work-record-template.md) outside disposable worktrees. Record the repository and task IDs, owner, event source, observed source state, expected and actual refs, guard evidence, authorization, effect, result, destination, next owner and recovery action. Before any retry reconcile remote and local state. Unknown effects require inspection before another write.

The developer owns the task branch, the integration owner resolves competing changes, reviewers judge the candidate and the release owner controls publication. Only an authorized issue owner changes disposition. Retain local restrictions and separate grants for each effect.

At each confirmed effect or stop, update the [operator handoff](operator-handoff.md)
from that checkpoint. Reuse it when the task resumes.

## Decision references

Use the applicable entries for the scoped transition. Worked examples are design evidence unless an execution record is identified.

| Source | Decision or evidence |
| --- | --- |
| [#50](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/50) | [Repository controls and differences](references/repository-profiles.md) |
| [#51](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/51) | [Branch selection and bootstrap](references/branch-plan.md) |
| [#56](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/56) | [Permission and retention preflight](references/permissions.md) |
| [#52](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/52) | [Isolated checkout and partial recovery](references/worktree.md) |
| [#54](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/54) | [Exclusive reservations and integration order](references/reservations.md) |
| [#53](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/53) | [Binding a task to its checkout](references/task-binding.md) |
| [#55](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/55) | [Commit evidence across merge strategies](references/commits.md) |
| [#57](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/57) | [Publish or resume one reviewed pull request](references/publication.md) |
| [#62](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/62) | [Minimal Git context for impact review](references/delta.md) |
| [#58](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/58) | [Merge verification and issue disposition](references/delivery-state.md) |
| [#59](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/59) | [Release manifest and reconciliation](references/release.md) |
| [#61](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/61) | [Safe cleanup and orphan reporting](references/cleanup.md) |
| [#60](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/60) | [Hotfix and conflict recovery](references/hotfix.md) |
| [#63](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/63) | [Isolated delivery and recovery evidence](references/delivery-exercise.md) |
