# Isolated delivery and recovery evidence

[Story #63](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/63) · [Owning workflow](../WORKFLOW.md)

Use [repository profiles](repository-profiles.md), the [task binding](task-binding.md) and [approval boundaries](permissions.md) before applying this exercise. Capture each change of state separately through [publication](publication.md), [delivery state](delivery-state.md), [release](release.md), [hotfix](hotfix.md) and [cleanup](cleanup.md). The [workflow index](../WORKFLOW.md#decision-references) traces the fourteen design stories. The following observations qualify only the specified subset.

## Method and scope

The operator authorized two disposable checkouts and private Git remotes. The exercise used [the consumer source revisions](../../ai-assisted-software-lifecycle/templates/pilot-record.md#compatibility-matrix) and retained the [W1 and C1 limitations](../../ai-assisted-software-lifecycle/references/consumer-outcomes.md) and [local vetoes](../../requirements-to-evidence/references/consumer-mappings.md). Each private repository started from the verified source tree with a synthetic base commit. Receive rules prevented direct task pushes to main. Worktrees, reservations, pushes, merged trees, conflicts, tags, content restoration and deletion checks used real local resources. Platform PRs, authorization, CI states and issue events were simulated. No live consumer GitHub mutation occurred.

AC walkthrough at 57c4f6e0: the existing publication path uses an authorized task worktree and fast-forward to main. A new task requiring the proposed develop profile would stop at missing bootstrap authority. The current path proves no develop integration or hosted PR control. For TSW retain branch-first policy and applicable Sonar gates. For CG retain local checks and claim evidence. Apply the same proof threshold in all three projects.

## Private Git observations

| Transition and result | TSW native Linux | CG Windows |
| --- | --- | --- |
| Synthetic issue 42, feature PR1 into develop, Integrated and open | ab4a45aae6dadaa005f12eaa4ed27377a74c914b | fca566b304aaae36e9b45c5d52a7373eb45a4f1a |
| Release PR2 into main and annotated v1.2.0 | 2a33a7e3d78b43954d59547a0fe2a6cfd434f84e | 293b82304b4714a023e4dc02cf9884c2779df636 |
| PR3 reconciles release into newer develop, then one closure on two requests | 3728a0f9a1ad83bbffd075a6cc4493083ac66526 | dcdce2e2f9586c117cdc3d2c3edb4b0ebe5a955d |
| Hotfix PR4 into main and annotated v1.2.1 | 2effd1b3cde1b670b1b9bb9622cd6476921bb768 | f5ebf3e0638e708d4f1eac02eb14b118a5dae4e6 |
| Conflict preserved, bugfix resolution through PR5 into develop | d273c0feb3ad5d8f5a6b1112e7d7bb7ae4f725de | 7f31042360e44ebe3ce1ec708b82900c3f14f17e |

Both profiles observed the following.

- Two simultaneous starts produced one reservation. After the feature push, loss of a simulated PR response left one durable PR record. Replay recovered it without another push. Queued and failed checks, stale approval and zero budget withheld integration.
- A docs change after the cut survived reconciliation. A refactor competing with the hotfix produced an actual conflict. The release owner retained both tips until the merged content included both behaviors. Restoring the prior fixture file left the patch tag unchanged. No deployed rollback was tested.
- An untracked file stopped task removal. After preservation checks the exercise verified remote absence before removing each worktree and checking local refs. A locked isolated spike resisted removal and was never pushed. Independent probes preserved an advanced head, detected ignored data, refused unsafe branch deletion after squash and retained a conflicting tag.

## Operator checkpoint and evidence

“PR1 is integrated into develop. Issue 42 remains open. Release and reconciliation are pending. Keep the branch and worktree. The release owner checks PR2 next. No repeat push is needed.”

The operator reported that this simulated message lacked information.
The [revised handoff](../operator-handoff.md#worked-example-after-integration)
adds user impact, evidence, approval scope and the exact recovery step.
The revised wording has not been independently validated.

The operator archive `Plan-17-evidence-c4c46dd.zip` contains source fixtures and logs. SHA-256 `5f845f9382a26923dada7e955dd6deb5894cf4b0a93b561fcf39466231efee65`. Follow PR1–PR5 in `exercise63-TSW.txt` and `repeat63-CG.txt`, plus `recovery63-TSW.txt` and `recovery63-CG.txt` for independent probes. The successful scripts recorded 2,962 ms and 35,800 ms respectively before final directory disposal. The first CG attempt left an open SQLite handle after Git checks. Explicit connection closure resolved the problem on repeat. All temporary checkouts, databases and remotes were removed. Failed-attempt cost and token usage are unavailable. Do not compare platform efficiency from these timings.

Accept the isolated recovery exercise. Hosted permissions, real PR and CI integration, actual release acceptance and deployment are NOT_RUN and qualification BLOCKED for those scopes. Each repository owner retains rollout and rollback decisions. Stop at any unmatched head, disputed authority or missing gate. Preserve independent evidence from the other project.

Acceptance references · TC-TST-6301 · TC-TST-6302 · TC-TST-6303
