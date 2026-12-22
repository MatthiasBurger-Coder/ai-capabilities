# Comparable outcome measurements

[Story #29](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/29) · [Owning workflow](../WORKFLOW.md)

Attach a measurement section to the [work record](../templates/work-record-template.md). Planned comparison → before first observation the measurement owner freezes versioned task, population, sample count, candidate, environment, exclusions, policy, control failures, source clocks, cost meter and observation windows. Match the same task and risk strata. Record all attempts, including failed, abandoned and resumed work. A late baseline leaves savings unavailable.

| Owner and source | Measure within each fixed window |
| --- | --- |
| Budget owner, [ledger](budget.md) | Distinct tokens and monetary total including retries divided separately by verified outcomes. Zero outcomes → undefined. Missing charges → known subtotal plus unknowns, no savings claim |
| Incident owner, correlated events | Intake to first actionable decision, independent confirmation and verified repair separately. List open cases and elapsed time separately. Count prompts requesting already supplied context |
| QA owner, matrix | First-attempt successes / all cases, accepted criteria / applicable criteria and justified reused checks / eligible checks. List omitted and blocked checks |
| Operations, follow-up register | Recurrences / repairs with full follow-up, escaped defects / releases observed. Also count repeat investigations, unsupported deferrals and reopened decisions with links |

Compare equal observation windows, report denominators and missing follow-up. Distinguish observed, estimated and unavailable values. Example two weekly cohorts of three attempts each have two verified completions each. Baseline 30 units for successes plus 10 failed gives 20 per completion. Candidate 26 plus 6 gives 16, down 20%. If a defect escaped only in the candidate, pause expansion despite savings. With three failures costing 32 report 32 and no unit value. A missing retry charge invalidates the percentage.

Observed → compare with quality limits and coverage → policy owner can revise thresholds only with linked comparable evidence, accepted risk and a rollback point. Restore prior policy on mandatory regression or exceeded harm tolerance and reassess. [B1](../templates/pilot-record.md#tsw-comparison-baseline-b1) was frozen before the pilot. Its one case per route and absent model telemetry constrain later conclusions.

Acceptance references · TC-REQ-2901 · TC-REQ-2902 · TC-REQ-2903
