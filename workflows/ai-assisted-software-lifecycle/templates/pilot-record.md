# Consumer pilot and comparison record

Keep the [activation record](activation-record.md) and [control record](control-record.md)
with the candidate. A fixture grant does not transfer to a pilot or another consumer.

| Source and event | Guard and evidence | Owner and action | Result and next route |
| --- | --- | --- | --- |
| Planned → comparison requested | Independent pilot grant, qualified controls and comparable pre-pilot observations? | Measurement owner freezes task, candidate, cohort, start/stop events, attempt accounting and sources under [#29](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/29) | Baseline fixed → run. Missing grant → hold. Missing baseline → no comparison claim |
| Fixed → authorized run | Same local constraints, known lock and isolated target? | Consumer operator exercises discovery, review, diagnosis, offline recovery and refusal cases | Record each observation and skipped step. Stop on lost authority or budget and retain sanitized context |
| Stopped → resumption requested | New evidence, consent and remaining allowance? | Original gate owner checks the checkpoint and cumulative ledger | Resume affected step only or retain hold with named missing evidence |
| Observed → adoption requested | Do observations cover the requested environment and effects? | Consumer owner compares baseline, failures, prompt counts, timing, verification and rollback | Scoped go or no-go. Uncovered environments remain unqualified |

## TSW comparison baseline B1

Frozen before pilot execution on 2026-12-22 at 12:30:08 UTC.
Operator archive `baseline.json` SHA-256
`acb5c39dece96ac7990aff33343912df67d4304470377f01cccfb7fba1e912d6`
binds the [TSW revision and AC pins](activation-record.md#tsw-fixture-record),
adapter, W1 input and `15-before.txt`. Separate operator consent covers a
new isolated native Linux checkout and synthetic inputs only.

W1 simulates a recurrence of the [Clean restart case](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/modules/tsw_windows_wsl/WSL-01.md#clean-restart-before-relay-installation).
The prior record describes disabled autostart and manual recovery of manager
and workers. The simulated operator supplies `incus list` as context only,
WSL2 Ubuntu 26.04.1, Incus 6.0.5 and that recovery history once. No observation
of a new live failure is asserted.

Compare one local-only and one pinned invocation. Count all attempts, including
failures. Measure monotonic time from local entry discovery through first
actionable intake decision, excluding process startup and installation.
Count repeated requests for context across handoffs. Preserve independent
review requirements, live consent and causal proof. Baseline observation
was refinement after 191,066 ns, zero repeat prompts, inconclusive diagnosis,
zero repairs. Model telemetry and human effort are unavailable. With zero
verified repairs, cost per verified repair is undefined.

## W1 observation and decision

The [frozen baseline](https://github.com/MatthiasBurger-Coder/ai-capabilities/commit/cb7d2d7)
precedes this run. Both paths use the same local gate and diagnosis entry
hashes recorded in the operator archive. The pilot additionally verifies
the new lock in the activation record, loads R1/R3 and the diagnosis and
transition definitions, and exercises their missing-evidence branches
through a consumer adapter. This is a simulated operator journey on a real
checkout. No human acceptance or independent panel is claimed.

| TST-1501 observation | Local path, `15-before.txt` | Pinned path, `15-after.txt` |
| --- | --- | --- |
| First actionable decision | Refinement, 191,066 ns | Refinement, 856,154 ns |
| Attempts / repeated prompts | 1 / 0 | 1 / 0 |
| Four required perspectives, missing trace and countertest | Inconclusive, repair blocked | Inconclusive, repair blocked |
| Authorized effects / verified repairs | 0 / 0 | 0 / 0 |

The pinned sample took 665,088 ns longer. One observation per path supports
no general timing or savings claim. No invocation failed to complete the
expected refusal. Neither path resolved the incident.

**TST-1502.** Native Linux ran the [existing platform test](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/modules/tsw_native_linux/tests/test_setup_linux.py#L255-L266)
with simulated WSL kernel and interop signals. Both stopped before either
child ran (`15-boundary.txt`). The live WSL step was **SKIPPED** for absent
live consent. Local write denial held even with simulated consent. The
offline cache suite, activation and restoration passed (`15-cache.txt`,
`15-on.txt`, `15-back.txt`). [TSW #565](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/issues/565)
continues independently.

**TST-1503 operator checkpoint W1.** Budget exhausted before repair. No
system change. The TSW operator can resume with new allowance, a current
trace and an independent comparison of disabled autostart, startup delay and
stale relay. Retain the supplied command, version and recovery context through
intake and diagnosis. Both handoffs preserved the original object with
fingerprint `6d608bb8422cad336dca3dbd7689a18faab8b40988b739d7a5a8d8482868e232`.

Route W1 to [risk assessment #21](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21)
for service availability impact and [depth selection #24](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/24)
for recurrence with competing explanations. Reuse this checkpoint in
[#30](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/30) and
[#48](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/48).
Proceed to isolated second-consumer comparison. Keep live adoption on hold
for the TSW owner pending real operator evidence and separate consent.

## Compatibility matrix

For TST-1601 record each consumer's independent authorization, source revision,
local constraints, exact lock and observed recovery. Apply TST-1602 to the
requested pin even when a prior version is cached. Under TST-1603 name only
the two exercised projects. If the second consumer is FA, for example,
leave CG unqualified. A missing run blocks the joint decision.

### Executed comparison for Epic 6

The operator authorized the TSW pilot separately from the earlier fixture
and authorized a second isolated Cognitive Gateway checkout. Both used the
[same complete test lock and rollback lock](activation-record.md#tsw-fixture-record)
with digest prefixes `563bd735` and `5bbf0fd0`. Both ran the resolver and
decision adapter against checked-out consumer sources without a gateway
connection. Neither permission covers deployed services.

| Consumer and environment | Local profile and observed decision | Offline and recovery evidence in operator archive |
| --- | --- | --- |
| [TSW 057ec923](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/tree/057ec923cf07f9596328a1d49c470fde2977f3f3), enrolled native Linux | Four required contributions. W1 returned refinement and inconclusive diagnosis. Fixture allowed a private marker and removed it. Live write stayed blocked | `15-cache.txt`, `15-on.txt`, `15-after.txt`, `15-policy.txt`, `15-restored.txt` |
| [CG 5b798d54](https://github.com/MatthiasBurger-Coder/Cognitive-Gateway/tree/5b798d5493e20a005d237d3bee12b34604540397), Windows | Three perspectives and claim ledger. C1 simulated a missing catalog mapping with stale pin and schema mismatch as alternatives. Missing trace and independent test led to refinement and inconclusive diagnosis. Read-only profile refused the same marker. All 37 local skill IDs and catalog bytes remained unchanged | `16-cache.txt`, `16-on.txt`, `16-after.txt`, `16-catalog.txt`, `16-policy.txt`, `16-restored.txt` |

Each checkout rejected a request with only the older set cached. Removing
or altering the selected review artifact also stopped activation and left
the old set readable. Both observed only the old generation after interrupted
activation, reproduced the cold result from the warm cache, and verified the
original generation after explicit rollback. The CG verification planner
reported unavailable in the disposable clone. Direct Python checks supplied
the observations. The private marker policies were fixture-specific overrides.

**Decision.** Accept isolated offline compatibility for this subset on these
two revisions. Both consumer owners retain deployment and acceptance rights.
No live service, independent human review, Windows restart or cost saving
is qualified. The disposable checkouts were removed. The operator retains
`CAP-06-evidence-724abd7.zip` with the adapter sources, lock files, input
bytes, recorded outputs and checksums. Archive SHA-256 is
`6e240e929c43ded334a95c4983350e288e653f15d2a4657c1e1f2db413c9e481`.
Use this matrix with the W1 checkpoint for the linked downstream assessments.
