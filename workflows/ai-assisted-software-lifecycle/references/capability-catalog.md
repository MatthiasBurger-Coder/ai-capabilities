# Capability catalog and release locks

Publish only [discovery headers](../templates/capability-contract.md#discovery-header-10)
in the index. The AC release maintainer owns shared names. Consumer maintainers
approve sources and map local or optional CG names to them. Discover by exact
ID, event and environment before loading the requested bodies.

## Record format 1

Use lowercase, dot-separated ASCII names qualified by provider. A release
key is (ID, positive integer revision). Publish each key exactly once.
Record contract version, approved repository, full commit, repository-relative
entry, SHA-256 of exact Git blob bytes, required edges and release status.
Give every supporting resource its own pin. Resolve relative paths within
the approved root. Reject escaping paths and ambiguous entries.

Each required edge names an ID and either an exact revision or an inclusive
integer interval. Enabled optional edges become required for that selection.
Lock the consumer, policy revision, catalog snapshot, requested roots, enabled
options and every selected key with its complete source tuple and exact edges.
Preserve the previous lock and verified artifacts for rollback.

## Example catalog and independent locks

These are illustrative header and root-lock excerpts for REQ-1001. They use
measured file digests from [AC](https://github.com/MatthiasBurger-Coder/ai-capabilities)
at path `workflows/ai-assisted-software-lifecycle/WORKFLOW.md`.
Both examples map the existing workflow to contract 1.0. Supporting resources
would also need locked entries before installation.

| ID | Revision | Commit | SHA-256 | Status |
| --- | --- | --- | --- | --- |
| ac.lifecycle | 1 | `2bdfb807accb45a598b71b76b0a0bc832a996ac7` | `c7c3e0c3892050bd4d3ab492cc8fcb25a363e88c3e32e3262dabc6a0f0958586` | supported |
| ac.lifecycle | 2 | `6dcbc9b952513e49f645c3536348cf3e87bdd612` | `e403ecc122294a1334528b5c042fb5d2f681a562539e060c13c4a870545a76a0` | supported |

| Consumer / lock | Policy / snapshot | Requested root | Frozen selection including tuple above | After publishing revision 3 |
| --- | --- | --- | --- | --- |
| TSW / T1 | P1 / S2 | ac.lifecycle 1 | row 1, digest prefix c7c3e0c3 | T1 unchanged |
| CG / C2 | P2 / S2 | ac.lifecycle 2 | row 2, digest prefix e403ecc1 | C2 unchanged |

## Release and selection transitions

| Source and event | Guard and evidence | Authority and action | Result and next route |
| --- | --- | --- | --- |
| Draft → release proposed | Unique key, allowed origin, immutable bytes, valid contract and satisfiable edges? | Publisher checks source and graph, records snapshot | Supported → discoverable. Reject duplicate keys even if bytes match, unknown sources or invalid graphs → publisher corrects draft |
| Unlocked request → profile selects roots | Can all reachable constraints and local restrictions hold together? | Consumer resolver uses the frozen snapshot and selection procedure below | Complete proposed lock → consumer approval. Conflict → return dependency paths to maintainer, active lock unchanged |
| Locked → new publication | Has the owner explicitly requested a change? | Consumer retains the exact lock unless a new selection is authorized | Unchanged or proposed replacement → [adoption and recovery](capability-ownership.md#adoption-and-recovery) |
| Supported → deprecation announced | Is there a recorded reason, replacement, migration path and support end? | Publisher labels metadata without replacing content | Deprecated → warn existing users, exclude from new selections. At withdrawal block use and refer to consumer owner for a supported pin |
| Active → regression | Is the retained lock still permitted and verified? | Consumer operator applies the recovery transition above | Restored → verify previous behavior. Otherwise isolate and request a replacement |

For a fresh selection, visit unresolved IDs in lexical order. Try supported
revisions highest first, intersecting constraints from every parent. Backtrack
on conflict. Stop at the first complete valid solution. Track the current
dependency path separately from completed nodes. A repeated ancestor rejects
that candidate with its cycle, while a shared leaf appears once. Never silently
relax a root or change an existing lock.

For REQ-1002, exact edges A1 → B1 → A1 yield that cycle and no replacement
for T1. Sibling requirements C1 and C2 for the same ID have an empty
intersection. Reject both requests before activation. A missing locked C2
cannot fall back to C1 even when C1 is cached.
Use the [activation record](../templates/activation-record.md) to qualify a selected lock.
