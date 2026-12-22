# Repository controls and differences

[Story #50](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/50) · [Owning workflow](../WORKFLOW.md)

Start with [CAP-01](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7#issuecomment-7946602691), [lifecycle ownership](../../ai-assisted-software-lifecycle/references/lifecycle-map.md) and [requirements coverage](../../requirements-to-evidence/references/coverage.md).
Unassessed repository → delivery requested → compare pinned policy with branch, repository and protection API readings → maintainer records observed configuration separately. If settings are unreadable mark unknown and refer to the repository administrator before affected writes.

## Observations on 2026-12-22

All three repositories returned default main, no observed develop, main protected=false and no classic main protection. Merge commit, squash and rebase were enabled. Automatic head deletion was off. GitHub auto-merge was enabled for CG alone. Ruleset bypass grants, actual required checks and issue closure automation remain unknown. Recheck at action time. A configured job alone proves no successful run.

| Snapshot and owner | Documented entry, isolation and checks | Adoption decision |
| --- | --- | --- |
| [AC c4c46dd](https://github.com/MatthiasBurger-Coder/ai-capabilities/tree/c4c46ddda274134c33b44b029df7657ece180213), workflow maintainer | AGENTS.md limits contents. No tracked Actions workflow. Observed per-story worktree, fast-forward publication and explicit issue readback | Reuse task isolation. Proposed develop route needs bootstrap |
| [TSW 057ec923](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/AGENTS.md), TSW maintainer | Parallel stream worktrees. Workflow creation publishes a branch only. Implementation push auto uses PR, Python quality, compatibility and applicable Sonar checks, then verified merge and deletion | Keep [dated names and branch-first rules](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/documentation/handbook/05-development/process/branch-governance.md). Local issue completion remains separate |
| [CG 5b798d54](https://github.com/MatthiasBurger-Coder/Cognitive-Gateway/blob/5b798d5493e20a005d237d3bee12b34604540397/AGENTS.md), CG maintainer | Ordinary verification via codex_verify. Rust, formatting and EPIC-04 closure workflows have PR triggers. No universal worktree or closure rule established | Extend with explicit isolation where authorized. Retain claim ledger and hook restrictions |

A missing develop branch and local TSW naming conflict with unconditional shared defaults. The repository owner decides adaptation. No setting changes follow from this assessment.

Acceptance references · TC-DOC-5001 · TC-GOV-5002
