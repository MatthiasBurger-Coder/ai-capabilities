# Locked activation and recovery record

Attach this record to the [consumer adoption decision](../references/capability-ownership.md#adoption-and-recovery).
Use [catalog selection](../references/capability-catalog.md) once to approve
a lock. Routine activation uses that lock alone.

| Source and event | Guard and observation | Consumer operation and authority | Result and next route |
| --- | --- | --- | --- |
| Prior set → install request | Trusted lock identity, consent, exact roots, platform and verified recovery set? | Operator checks policy and traverses exact reachable edges once per key | Valid closure → stage. Unknown authority or invalid graph → hold without replacement |
| Staging → artifact needed | Does the private cache contain the required digest? | With fetch rights import a missing artifact from the pinned source. Offline read cache only. Verify each artifact before use | Missing offline, stale or corrupt → reject selection, retain prior set. Complete → commit eligible |
| Complete → authorized activation | Do all staged bytes and local entry bindings match? | Consumer exposes one complete generation in one commit. Readers bind one generation per operation | Record observed lock and digests. Interruption → restart and compare with old and new manifests. Mixed set → isolate |
| Active → retry or rollback | Is requested lock still approved and fully available? | Repeat verification and commit for the exact requested set | Compare discovery and content with baseline. Failed verification → operator recovery, never select a substitute |

Record operator grant, source and consumer revisions, lock IDs, enabled roots,
environment, cache mode, each fault and observation, execution reference,
remaining limitations and go/no-go owner. Keep local skill discovery intact.

## TSW fixture record

The repository operator authorized an isolated disposable TSW copy, private
cache, interruption, corruption, controls and restoration in the CAP-06 session.
The operator separately authorized the enrolled native Linux test host.
No live services, production writes or paid calls were authorized.

- [Consumer source](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/tree/057ec923cf07f9596328a1d49c470fde2977f3f3)
  matched Git tree `2c663c6eaa14ba2d3d5b6a31983e6b3be7c6420d`.
  Python 3.14.4 ran in the isolated checkout. The fixture resolver SHA-256
  was `c4238fec30f771d6570b41715fc0a33d65244d77376e0da1e39d668c4aff6dd3`.
- Old lock `5bbf0fd042e3b18a1cbf569a5883cdf6553e0f04fb08b88364d802ffbd3e735c`
  selected the [prior lifecycle](https://github.com/MatthiasBurger-Coder/ai-capabilities/tree/6dcbc9b952513e49f645c3536348cf3e87bdd612)
  and transition model.
- New lock `563bd7358ff3c36f509140e214f5f87aab64311fd4e6a98ffd26a3b4d245be21`
  selected [review and diagnosis](https://github.com/MatthiasBurger-Coder/ai-capabilities/tree/5aed8ccda8554337e81696da439f712990425807)
  with one shared transition model. The unrelated documentation workflow
  stayed out of both cache and active set. The test used the indicated
  decision sections only, with local skill entries unchanged.

| Executed case | Observed result in operator evidence archive, file `11.txt` |
| --- | --- |
| REQ-1101 | Cold import from approved artifacts and warm resolution without a source returned identical key, lock and byte digest mappings |
| REQ-1102 | Old-only cache, missing review and tampered review each failed. All old rows remained readable |
| REQ-1103 | A second reader saw old rows during the SQLite transaction. Forced process exit 73 before commit left old rows on fresh process restart. Offline retry activated the full new set and explicit rollback restored the full old set |

Fixture decision for [#11](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/11)
is pass for local transactional activation. The consumer operator may proceed
to control checks. This covers process interruption before commit, with no
claim about hardware loss or production rollout. Executable fixtures and raw
run records remain with the operator outside this reference repository.
