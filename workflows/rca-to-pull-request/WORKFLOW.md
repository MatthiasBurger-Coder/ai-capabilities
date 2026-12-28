# From incident report to verified pull request

Workflow ID `ac.rca-to-pull-request` · Adoption procedure for a repair request that ends at PR handoff.

Use this route from the [lifecycle](../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection) when the caller requests diagnosis, causal repair, verification and a PR. For diagnosis alone, return the [diagnostic report](../ai-assisted-software-lifecycle/references/diagnosis.md). This procedure installs no automation and grants no permissions.

## Bind the assignment

The coordinator opens one [work record](../ai-assisted-software-lifecycle/templates/work-record-template.md) per independently releasable defect. Bind the parent, children, acceptance IDs, triggering observation, expected behavior, supported clients, deployed build, baseline SHA, consumer instructions, capability revision and previous RCA runs. Identify shared causes, files, contracts and integration tests. Keep independent scopes moving when one stops. A common symptom alone cannot join two causes.

Record the exact boundary for read-only inspection, isolated reproduction, edits, tests, commits, push, publication and issue updates. Bind the local resolution owner, original procedure and version through the [review profiles](../ai-assisted-software-lifecycle/references/review-profiles.md). For example, a consumer adopting the CG repair profile follows its linked resolution skill, gatekeeper and scoring record. Use only the selected profile. If the binding is missing, continue permitted diagnosis and return the resolution decision to its owner.

Apply the [shared transition contract](../ai-assisted-software-lifecycle/references/transition-model.md) and [budget](../ai-assisted-software-lifecycle/references/budget.md). Continue automatically across authorized transitions. Record the observed result before advancing. Preserve evidence outside disposable worktrees.

## Diagnose and select a repair

| State and event | Question and evidence | Action and authority | Result and next route |
| --- | --- | --- | --- |
| Reported → scope bound | Which build, client, configuration and observed effect does the report cover? | Incident coordinator runs or revalidates the [read-only diagnosis](../ai-assisted-software-lifecycle/references/diagnosis.md) with scoped reproduction, evidence register and independent countertests. | Report received → check eligibility. Missing runtime proof stays visible per client. |
| Report received → causal decision due | Does the [stop gate](../ai-assisted-software-lifecycle/references/diagnosis.md#stop-gate--loop-breaker) permit R3 for these causal IDs, risk and revision? | Gate owner compares prior run signatures before dispatch. Preserve every hold and its owner. | Eligible confirmed defect → invoke the bound Three Amigos resolution once. Inconclusive → named evidence acquisition within limits. Repeat hold → operator handoff. No product edits on either hold. |
| Confirmed → options requested | Do all required independent contributions cover the same mechanism? | Solution Architect traces ownership and alternatives. Implementation Engineer traces execution, dependencies and rollback. Quality & Risk Engineer supplies counterexamples and discriminating tests. Follow the selected procedure for independent proposals, scoring, peer challenges, reconciliation and vetoes. | Record option IDs, initial and revised judgments, rejected alternatives and objections. Agreement → readiness review. Missing contributor or unresolved veto → hold with decision owner. |
| Agreement → implementation requested | Does the chosen option interrupt the demonstrated cause within approved behavior? | Resolution owner locks examples, expected before/after observations, evidence levels and rollback under the original readiness gates. Route changed behavior to [requirements](../requirements-to-evidence/WORKFLOW.md) and material design changes to [architecture](../architecture-design/WORKFLOW.md). | R6 returns the actual decision. Approved scope and edit authority → prepare baseline. Changed causal premise → diagnosis. Unapproved product decision → owner. |

## Implement and qualify

| State and event | Question and evidence | Action and authority | Result and next route |
| --- | --- | --- | --- |
| Ready → work assigned | Are baseline, task binding, write scope and shared dependencies reconciled? | Developer follows [Git delivery](../git-delivery/WORKFLOW.md) for branch, isolated worktree and reservations. Capture pre-existing failures. | Bound checkout → RED. Drift or conflicting ownership → reconcile before editing. |
| Baseline → regression added | Does the test fail on the original code for the intended causal reason? | Developer runs the regression with synthetic fixtures and captures command, failing assertion and trace. If automation cannot observe the cause, use a repeatable observation only where the assignment and profile allow it. | Expected failure → GREEN work. Wrong failure, unexpected pass or missing discriminator → revisit test or diagnosis. |
| RED → repair authorized | Is the diff limited to the agreed repair? | Developer implements and reruns the same check without weakening its oracle. Refactor within scope and rerun affected checks. | GREEN → qualify. Mismatch → bounded correction. New mechanism → reopen causal review. |
| GREEN → integration proposed | Does the assembled candidate preserve each outcome and shared invariant? | Integration owner reconciles dependent edits, rechecks the combined SHA and executes the [test matrix](../requirements-to-evidence/templates/test-matrix-template.md). Compare real clients, services and persistence wherever required. | Qualified evidence → completion review. Missing environment → hold affected claims. Regression → isolate the failing change. |
| Candidate → completion evidence received | Is the original trigger harmless because the causal path changed? | Independent reviewers apply the selected resolution completion and recording gates. Check negative cases, access boundaries, compatibility, residual risk and rollback. | Accepted local evidence → publication preflight. Open findings → responsible owner. PR-only checks remain pending until observed. |

For a shared shopping application, exercise the actual card control on each affected client, observe selection, confirmation and persistence, then reload on a second client. Compare the same shopper with a different shopper. For navigation, switch actual browser tabs and compare valid and revoked access. A direct API call can isolate a layer but cannot establish a UI result.

## Publish and hand off

| State and event | Question and evidence | Action and authority | Result and next route |
| --- | --- | --- | --- |
| Reviewed → publication requested | Which slices qualify together against the approved base? | Integrator groups compatible changes only after combined verification. Split independent accepted work from blocked changes. Check staged scope and [commit evidence](../git-delivery/references/commits.md). | Authorized clean scope → [publish or resume](../git-delivery/references/publication.md). If local policy permits a draft for pending external checks, list each gap and withhold readiness. |
| PR observed → checks pending or changed | Which required checks, approvals, CI runs and applicable Sonar quality gate belong to this exact head and current base? | Delivery owner monitors within the agreed window and records run URLs and outcomes. Compare failures with baseline. Apply [bounded recovery](../ai-assisted-software-lifecycle/references/retry.md) to authorized candidate defects. | New commit → repeat affected reviews and qualification, then refresh PR evidence. Missing, skipped, stale, failed or timed-out required result → hold with check owner. All gates satisfied → recommend merge. |
| Decision or stop → record due | Can another operator resume from the evidence? | Coordinator updates authorized tickets and PR using the [handoff record](handoff.md), reads back links and reconciles ambiguous writes before retry. | Report actual disposition, pending owners and PR URL. End at handoff. Merge, issue closure, deployment and cleanup require their own decisions. |
