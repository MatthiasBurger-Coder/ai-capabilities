# Exclusive reservations and integration order

[Story #54](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/54) · [Owning workflow](../WORKFLOW.md)

Before [checkout](worktree.md), the coordinator compares candidate task, owner, branch, resolved path, base SHA, changed files, generated outputs, interface consumers, dependencies, cost scope and integration owner. Store reservation ID, generation, expiry and heartbeat under the project authority.

| Source and event | Guard and evidence | Coordinator action and result |
| --- | --- | --- |
| Free → start | No active task, branch or path collision and no dependency cycle? | Atomically claim all binding keys once. Only the winner receives a generation token. Loser reads existing owner, cannot reassign or clean |
| Reserved → delta discovered | Shared file, incompatible interface, stale base or generated file overlap? | Pause conflicting writes. Integration owner records order, refreshes base and repeats affected checks. Refer disputed ownership to [review selection](../../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection) |
| Active → handoff | Old owner stopped, changes preserved, new owner accepts checkpoint? | Atomically transfer to next generation. Reject writes with old token. Carry [budget](../../ai-assisted-software-lifecycle/references/budget.md) and outstanding decisions forward |
| Expired → recovery | Has owner stopped and have locks, edits, registry and remote refs been inspected? | Quarantine until owner or authorized recovery lead confirms transfer. Expiry alone grants neither takeover nor deletion |

Exercise A edits help and B edits unrelated test data, so proceed separately. If both change response codes, flag the shared contract even in different files. Integrator lands producer A first, then rebases B under authority and reruns the consumer check. If A also depends on B, stop the cycle and split out an agreed interface. An expired A with dirty files remains reserved for recovery while disjoint C continues.

Acceptance references · TC-GOV-5401 · TC-GOV-5402
