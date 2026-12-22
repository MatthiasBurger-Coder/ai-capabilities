# Branch selection and bootstrap

[Story #51](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/51) · [Owning workflow](../WORKFLOW.md)

Bind repository ID, immutable issue node ID, current issue number, approved type and slug to a single task. Fetch the exact source ref and record its full SHA and permitted target before making a branch. For task branches use `<type>/<issue-number>-<kebab-case-slug>` with lowercase ASCII letters, digits and single internal hyphens. Check Git ref validity, case and path collisions and [local exceptions](repository-profiles.md).

| Classification event | Source at fetch | Proposed name | Allowed target and next decision |
| --- | --- | --- | --- |
| Feature, bugfix, refactor or docs selected | origin/develop | Same type prefix plus task suffix | develop for integration |
| Investigation selected | origin/develop | spike plus task suffix | Isolated. Explicit promotion requires a new scoped integration decision |
| Release approved | origin/develop | release/<semver> | main then reconciliation into develop |
| Urgent production correction approved | origin/main | hotfix plus task suffix | main then reconciliation into develop |

Unbound → task selected → maintainer verifies profile and ownership. For issue 42 at fetched develop D, select `feature/42-rca-skill` at D targeting develop. Matching existing ownership goes to resume. A different task, moved base, unknown remote or missing develop blocks creation. Never silently substitute main. A repository administrator may separately authorize a bootstrap from an identified baseline with recorded protections and recovery. Verify the resulting remote ref and refresh the plan before checkout.

Acceptance references · TC-TECH-5101 · TC-GOV-5102
