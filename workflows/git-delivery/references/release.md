# Release manifest and reconciliation

[Story #59](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/59) · [Owning workflow](../WORKFLOW.md)

After [verified integration](delivery-state.md), the release owner compares changes with the published API. Use the consumer's version policy. For stable SemVer, choose major for incompatible change, minor for compatible additions, patch for compatible fixes. Record approval for exceptions and prereleases. Freeze version, previous verified tag, fetched develop SHA, included task and PR links, acceptance results, [artifact locks](../../ai-assisted-software-lifecycle/references/capability-catalog.md), migration notes, limitations, recovery target and rollback owner.

| Source and event | Release guard and evidence | Authorized action, target and recovery |
| --- | --- | --- |
| Candidate → release cut | Approved scope at D, version available and [source retention](permissions.md) assured? | Cut release/1.2.0 from D. Review changes and use [PR flow](publication.md) into main. No direct target push |
| Merged → publish requested | Read back integration result M on main and verify exact artifact checks and approvals | Create annotated v1.2.0 at M under tag authority. Publish only that ref. Verify remote tag object, annotation and peeled SHA M |
| Partial → publication resumed | Does an existing tag resolve to the intended verified commit and annotation? | Matching tag → resume missing release notes or artifacts. Conflict → stop without moving or deleting tag. Verify each published digest |
| Published → reconciliation requested | Compare M with current develop including post-cut commits | Open reviewed reconciliation PR carrying main changes into develop. Verify release content and newer work. Conflict → retain refs and assign integrator |
| Reconciled → task assessment | Do manifest and acceptance cover each issue? | Evaluate [disposition](delivery-state.md) individually. Retain source until these decisions complete |

If deployment health regresses, halt rollout. The authorized operator restores the previous verified artifacts and compatible data state, checks health, and records the outcome. Keep published history and use a corrective version. Failed restoration or unsafe migration stays escalated with the recovery owner.

Acceptance references · TC-TECH-5801 · TC-GOV-5802 · TC-TECH-5803
