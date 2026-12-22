# Control decision and qualification

Record a row for each protected transition. Resolve conflicts through the
[ownership map](../references/capability-ownership.md#resolve-conflicts-before-adoption).
The consumer enforces controls at each operation. A shared recommendation or
optional gateway response cannot authorize dispatch.

| Guard ID and source revision | Candidate, environment and event | Evidence and applicable local restriction | Decision owner and enforcement point | Actual decision, effect and balance | Run reference, qualification and next owner |
| --- | --- | --- | --- | --- | --- |
| | | | | | |

## Evaluation transitions

| Source and event | Question and source | Authority and action | Result, target and next route |
| --- | --- | --- | --- |
| Pending → request received | Valid [handoff](capability-contract.md) and compatible local policy? | Consumer intake validates before any effect | Invalid → return to producer. Conflict → reject profile. Valid → authorization |
| Valid → effect proposed | Is the exact operation granted by current policy and operator? | Consumer action owner checks consent and local denials immediately before dispatch | Missing or denied → no effect, record refusal and grant owner. Allowed → check applicable budget |
| Eligible → metered call or retry | Does the [ledger policy](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/23) allow this reservation including outstanding work? | Budget owner sets fallback. Dispatcher atomically reserves before sending. Apply [checkpoint policy](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/27) to retries | Unknown required measurement, exhaustion or excess → checkpoint, retain holds and identify missing proof. Otherwise reserved → dispatch once |
| Reserved → measurement arrives | Is a reliable charge linked to an unsettled reservation? | Ledger settles once, returns unused balance and preserves cumulative use across re-entry | Known balance → reassess next call. Missing charge → apply recorded fallback, never infer zero |
| Documented → qualification requested | Is there an authorized, revision-bound observation of enforcement? | Consumer verifier compares expected disposition and actual effects including refusals | Match → qualify only that control and scope. Mismatch → failed, refer to owner. No run → NOT_RUN, qualification BLOCKED |

## Worked control record for CAP-08

[TSW fixture grant and exact revision](activation-record.md#tsw-fixture-record),
policy P14.1, measured usage required, no fallback estimate. The TSW operator
owns grants and the fixture budget. The executing consumer adapter
`controls.py` has SHA-256
`1470fe192f0f97bb64f628fbbc7b206a1e0f9af0cf284fe58310580cafb41a1c`.
Operator archive `14.txt` records the following executed observations.
These are synthetic amounts and isolated in-process decisions on native Linux.

| Control and source | Enforcement point and observed result | Qualification and remaining allowance |
| --- | --- | --- |
| GOV-1401, [local authority](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/AGENTS.md) and P14.1 | Fixture dispatch rejected malformed type, omitted consent rule, missing grant and locally denied write with zero callbacks. Permitted read invoked one callback | Pass, unmetered |
| GOV-1401, [consumer activation](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/.agents/activation/resolver.py) | Existing resolver rejected an unapproved external skill and preserved mandatory gates | Pass, unmetered |
| [GOV-2303/2304](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/23) | At 9,700 of 10,000 a 500 request stopped. Two concurrent 200 requests met at a barrier. B reserved 200, A stopped | Pass, 100 free |
| [GOV-2702/2703](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/27) | Retry for 200 stopped on the same ledger. Retry without evidence failed. Settlement charged 180, released 20 and rejected duplicate reservation. Resume charged 20 | Pass, 100 free |
| GOV-2305 | Final 100 settled, next unit withheld | Pass, zero free |
| GOV-1402 / GOV-2306 | Separate 300 allowance lost telemetry after reserving 200. Unknown actual usage retained the hold and blocked retry | Pass, 100 unreserved, no dispatch permitted |

GOV-1403 boundary example: production enforcement has no authorized run.
Record **NOT_RUN / BLOCKED** for that scope. The fixture results support a
separate pilot decision by the consumer owner. They establish neither
production enforcement nor completion of the linked ledger and retry stories.
Use the [pilot record](pilot-record.md) for a separately authorized comparison.
