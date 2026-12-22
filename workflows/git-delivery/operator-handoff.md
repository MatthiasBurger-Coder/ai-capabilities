# Operator handoff at a delivery checkpoint

Use the [existing work record](../ai-assisted-software-lifecycle/templates/work-record-template.md#handoff-and-observed-outcome)
and [issue summary](../requirements-to-evidence/references/enrichment.md).
Render the same facts for publication, integration, release and recovery.
Keep live status separate from simulations. Start with what the operator can
use now and whether they need to act.

| Source and event | Evidence and guard | Action and result | Next route |
| --- | --- | --- | --- |
| Active task → effect confirmed or blocked | Which candidate, environment and last successful check are proven? | Coordinator records the verified boundary, missing decision and retained resources | Name the next owner, exact resumption event and stop condition |
| Paused → new event or retry | Does the observed repository, PR, head, target and task still match the checkpoint? | Owner reconciles first. Reuse matching evidence and completed effects | Resume the first missing step. On drift identify the changed fact and return to assessment |
| Reported → operator finds a gap | Can the reader tell what changed, who acts next and whether retry is safe? | Coordinator revises the summary with sourced facts and labels unknowns | Keep the prior response. Do not mark the revision user-validated without feedback |

## Reusable message

1. **User impact.** Name the project, issue, task outcome and environment.
   Say what is usable, what remains unchanged and any immediate operator action.
2. **Last confirmed effect.** Give the observation time or event, branch pair,
   PR link, exact result revision, check result and evidence locator. Separate
   integration, release, deployment and service health.
3. **Outstanding decision.** Identify missing checks, approval authority,
   retained resources, exposure and recovery point. Mark an unknown explicitly.
4. **Next action.** Name the responsible person or accountable role, trigger,
   first step, expected proof and escalation route. Include an agreed deadline
   when one exists. State which completed actions must not be repeated.

## Worked example after integration

**TSW isolated exercise, synthetic issue 42 — recovery behavior has reached
develop. No operator action is required.** There is no new installable release
at this checkpoint. The deployed service is unchanged. Do not rerun setup,
repeat the push or resubmit the incident.

**Confirmed at PR1.** The simulated review accepted
`feature/42-recovery` at `ecc6b4296d06004d05a209c59a70a10f6ee4c826`.
The exercise verified the resulting develop commit
`ab4a45aae6dadaa005f12eaa4ed27377a74c914b`. The lost response was
reconciled to one PR. See the [TSW exercise record](references/delivery-exercise.md#private-git-observations)
and `exercise63-TSW.txt`, PR1. These are fixture identifiers. Hosted CI and
live deployment have no result here.

**Issue 42 stays open.** Keep the task branch, worktree and reservation.
The release owner must verify inclusion in the release manifest and obtain
the release approval. No individual approver or deadline was assigned in
this simulation.

**Resume at the release decision.** Once approval is available, the release
owner verifies the recorded base and looks up the release PR for
`release/1.2.0` into `main`. Reuse it if present. Stop on a different tip
and send both revisions to the integrator. After PR2, verify the main result
and annotated tag, then confirm PR3 carries the change back to develop without
losing intervening work. Only then assess issue closure and cleanup.

**Later outcome.** PR2 and PR3 were verified in the exercise, the simulated
issue closed once and the task resources were removed. The [full record](references/delivery-exercise.md)
also distinguishes the later hotfix and rollback probes from this checkpoint.
None of these observations confirms deployment to an operator's system.
