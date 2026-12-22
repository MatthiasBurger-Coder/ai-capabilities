# Cumulative budget and reservation ledger

[Story #23](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/23) · [Owning workflow](../WORKFLOW.md)

The budget owner records scope, usage source, currency or token unit, limit revision, threshold decisions and tighter consumer caps in the [control record](../templates/control-record.md). Starting hypotheses XS/S/M/L/XL are 1k/5k/20k/50k/100k total model tokens. XXL needs an explicit estimate. Only an authorized, recorded revision raises a limit. Start with deterministic checks, load only relevant inputs, use the least costly model meeting the task's capability and verification needs and stop when the guard is answered.

| State and event | Guard and evidence | Owner, effect and next route |
| --- | --- | --- |
| Open → proposed call | Is measured balance reliable and the maximum request within free allowance? | Dispatcher atomically checks and reserves by unique call ID before starting. Excess → checkpoint. Unknown mandatory telemetry → hold with missing source |
| Reserved → response or failure | Does the charge correspond to one unsettled ID? | Meter settles actual use once including failed work, returns unused hold. Missing usage keeps the hold and blocks dependent dispatch. An overrun is recorded in full and escalated |
| Settled → threshold crossed | Compare cumulative distinct charges with approved thresholds | Lead warns once at 70%, requests scope reassessment at 85%, checkpoints before further paid calls at 100%. Record all crossed thresholds, enforce strongest response |
| Checkpoint → retry or escalation | New evidence, owner decision and sufficient allowance? | Reuse the same ledger and local round counters or remain stopped with objection and resumption owner |

Free = cap minus settled charges minus outstanding holds. Reserve within all applicable caps in one decision. Store parent ID, reserved, actual, released, free, status and provenance. Treat cached input and tool results already counted by the provider as subsets. Add distinct input and output across delegated calls once. Never add a parent rollup again. Keep estimates, measurements and unknowns distinct. Monetary estimates require dated model and price source.

## Worked ledger, token units

| Event at cap 10,000 | Charged total | Held | Free | Decision |
| --- | --- | --- | --- | --- |
| Lead reserved 5,200, used 5,000 | 5,000 | 0 | 5,000 | Release 200 |
| Two reviewers reserve 1,000 each | 5,000 | 2,000 | 3,000 | Both fit |
| Both settle in full | 7,000 | 0 | 3,000 | One warning |
| Escalation costs 1,500 | 8,500 | 0 | 1,500 | Reassess |

[Executed fixture cases](../templates/control-record.md#worked-control-record-for-cap-08) cover competing requests, overrun refusal, retry, exact exhaustion and lost telemetry. Use the same cases for consumer verification. Thresholds remain configurable.

Acceptance references · TC-GOV-2301 · TC-GOV-2302 · TC-GOV-2303 · TC-GOV-2304 · TC-GOV-2305 · TC-GOV-2306
