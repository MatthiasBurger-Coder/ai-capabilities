# Capability ownership and adoption

Use this decision with [Adopt and start](../WORKFLOW.md#adopt-and-start).
For each consumer and proposed revision, separate the method, its local
binding and the authority to act. Record each part in the
[project policy](../templates/project-policy-template.md#shared-capabilities-in-scope).

## Ownership map

The [CAP-01 audit](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7#issuecomment-7946602691)
and [path inventory](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7#issuecomment-7946582283)
identify the source versions for this decision. The baseline covers
ai-capabilities (AC) `2bdfb807`, Tiny-Swarm-World (TSW) `a420710d`,
Cognitive-Gateway (CG) `2bbe67e1` and forensic_analytics (FA) `b3ffed5d`.
The map assigns responsibility for future reuse. Existing files remain under
their source owners until a consumer adopts a specific revision.

| Family and classification | Canonical owner and decision | Permitted extension in the consumer |
| --- | --- | --- |
| Lifecycle, requirements, planning, architecture and documentation — shared method | AC workflow maintainers define transitions, questions and evidence semantics | Bind domain requirements, events, ticket states, architecture constraints and delivery boundaries |
| Shared reviews and perspectives — shared method | AC owns the review definition, assignments and outputs inside the relevant workflow, including [Five Amigos](../../five-amigos-round-table/WORKFLOW.md) | Consumer review owner selects applicable gates, requires independent contributions where mandated and enforces project-specific evidence |
| Readiness, solution approval, incident resolution and acceptance — local policy | Each consumer's designated decision owners retain separate approvals, vetoes and completion criteria | Bind required participants, issue records, repair authorization and sign-off to each decision |
| Root cause analysis (RCA) — shared method candidate | AC owns the proposed diagnostic method and handoff format | Consumer incident owner binds entry point, host limits, evidence locations and escalation to local resolution |
| Skills, prompts, templates and handoffs — shared method where accepted | AC owns reusable process steps and record fields within workflows | Adapt caller inputs, relative references, identifiers and additional required fields |
| Project skills, agent configuration and orchestration — local policy | Consumer maintainers own domain behavior, discovery, dispatch and tool access | Select active entry points, bind local agents and narrow operations |
| Distribution and validation — shared method | AC defines selection, dependency, integrity and control evidence contracts | Consumer maintainers own pins, resolver, cache, activation, validators, CI and executed test results |
| Governance and operations — local policy | Consumer policy and operator authorities own permissions, budgets, data use, quality gates and release decisions | Bind enforcement, measurements, refusal handling and recovery to the local environment |
| Optional CG integration — mapped definition | CG maintainers own typed catalog definitions, schemas and service behavior | Map a local ID and pin to a CG ID and version, opt into permitted feedback and retain a local route |
| Unverified duplicates or domain fit — inactive candidate | Source maintainer retains the original, consumer owner decides applicability | Record a comparison or exclusion only, pending caller and dispatch evidence |

At the audited revisions TSW requires four readiness roles, FA requires five
including Java and React, and CG requires three perspectives with cross-checks.
Keep these bindings distinct. An AC review recommendation cannot substitute for
any of them or authorize repair, acceptance or release. CG as a consumer applies
its own policy. As a service it has no approval rights over another project.

## Resolve conflicts before adoption

1. **Requirements.** Preserve mandatory shared obligations for the selected
   version and all applicable consumer requirements. A local profile can add
   constraints or fill an extension point. Reject omissions and weaker
   substitutions. If obligations are incompatible, retain the existing local
   route and refer the disputed clauses to their respective owners through
   [conflict resolution](../../requirements-to-evidence/references/clarification-and-conflict-resolution.md).
2. **Permissions.** Restrict each action to the intersection of applicable
   grants and limits. A local denial wins over a shared request. Missing or
   uncertain authority blocks the affected action. Only the authority that
   controls a restriction can change it.
3. **Evidence.** Require the shared evidence plus any local proof for the
   same candidate, scope and environment. The consumer acceptance owner
   resolves discrepancies against original observations. Withhold qualification
   for stale or conflicting results, missing independent input or absent runs.
   A template, recommendation or cached decision alone cannot prove enforcement.

## Adoption and recovery

Apply the [transition model](transition-model.md) separately to each binding.
Record the observed outcome and next owner in the [work record](../templates/work-record-template.md).

| Source and event | Guard and evidence | Action and authority | Result, target and next route |
| --- | --- | --- | --- |
| Unclassified → maintainer proposes reuse | Do pinned sources, caller references and active discovery establish scope? | Source and consumer maintainers split the family using the map | Classified → compare profile. Unknown → inactive pending consumer investigation |
| Classified → profile submitted or changed | Does the versioned policy comparison satisfy all three conflict rules? | Consumer policy owner records differences and rules on compatibility | Compatible → plan migration. Weaker → rejected, return to author. Unresolved → hold for rule owners |
| Compatible → operator reviews migration request | Are target, operations, previous verified set, recovery and consent documented for this scope? | Consumer owner checks grants and reserves the isolated target within authority | Authorized → stage only the pinned dependency closure. Missing grant → pending consent, continue contract work |
| Authorized → consumer stages candidate | Do integrity, offline resolution, entry points and control checks agree with the lock and prior behavior? | Authorized consumer operator verifies in isolation and records observations | Verified → seek scoped adoption decision. Failure → discard staging and verify prior set. Unknown → hold qualification |
| Verified → activation requested | Do consumer approval and recovery authority cover this exact destination and pin? | Authorized operator activates the complete set and rechecks discovery, controls and evidence | Confirmed → active for that destination only. No grant → hold. Interruption, mismatch or regression → recovery |
| Active or uncertain → rollback requested or failure detected | Are the prior lock, artifacts, profile, entry points and restore rights available? | Consumer operator restores the complete prior set and checks revisions, dispatch and gates after restart | Verified → restored, record cause before retry. Missing authority or failed check → isolate and escalate to operator, qualification blocked |

Keep the previous set available through verification. Never follow a moving
branch automatically. With CG unavailable, continue authorized local work
from verified pins. A missing dependency blocks only the affected selection.

## CAP-02 walkthrough and handoff

These are static decisions for [#8](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/8).

| Requirement / acceptance / test | Input and decision |
| --- | --- |
| GOV-801 / AC-GOV-801 / TC-GOV-801 | A shared review requires a TSW issue evidence link. AC maintains the review definition. TSW adds the link requirement and its acceptance owner checks the candidate's issue record before accepting the result. |
| GOV-802 / AC-GOV-802 / TC-GOV-802 | A TSW profile allows live verification while omitting [explicit operator consent](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/a420710d9d7bc2342e50879e60b2a3ea201c6287/AGENTS.md). Reject the profile before activation. Return it to the profile author to restore the guard. Existing WSL delivery continues under its own controls. |
| GOV-803 / AC-GOV-803 / TC-GOV-803 | No disposable target approval is recorded. Keep the fixture request below pending and live changes blocked. AC maintainers can draft the shared contract offline. |

### Fixture request at the CAP-02 decision

The following records the initial request. See the [subsequent grant and run](../templates/activation-record.md#tsw-fixture-record)
for the isolated qualification scope.

The TSW repository owner [MatthiasBurger-Coder](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World)
can authorize the proposed disposable TSW fixture
`tsw-cap-qualification` or identify its delegated operator. Record the actual
operator's consent, target identity, consumer revision, permitted operations
and recovery scope before use. The proposal is an isolated checkout with a
private cache, synthetic data and disposable activation state, separate from
the working tree, WSL delivery, live hosts and the [#15 pilot](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/15).
At CAP-02 no fixture operation had been approved.

| Scope requested | Operations and recovery evidence |
| --- | --- |
| [#11 resolution](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/11) | Install approved pins cold, repeat offline, remove or corrupt cached copies, interrupt before commit, restart, retry and roll back. Capture old and new lock IDs and observations proving no mixed set. |
| [#14 governance](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/14) | On the same fixture within the approved scope, exercise malformed inputs, missing approvals, conflicting controls, denied writes, [#23 ledger limits and missing telemetry](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/23) and [#27 retries](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/27). Record policy revision, decision owner, remaining allowance and observed effects. |

The fixture operator would snapshot the baseline before mutation, apply the
recovery transition after each destructive case, retain sanitized evidence
and dispose of the isolated state after verified recovery. No production
writes, real spend or pilot changes are in scope. At intake both runs were
**NOT_RUN** and both qualifications **BLOCKED** pending consent. The subsequent
[activation](../templates/activation-record.md) and [control](../templates/control-record.md)
records establish the results before the [separate pilot](../templates/pilot-record.md).

### Migration order

AC maintainers take the ownership decision to [#9](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/9)
for versioned contracts after review. Start extraction with the nine matching
TSW/CG RCA files in the inventory. Fold the five prompt responsibilities into
the workflow and compare the four references covering handoff schemas, gates,
methodology and reporting. Both consumers must verify relative dependencies,
evidence IDs, countertests, round limits and blocked outcomes. Compare the 13
matching TSW/FA templates with their callers before reuse. Keep ambiguous
`.agents` and `.codex` dispatch and unrelated analytics skills inactive for
adoption until verified. After fixture qualification and separate approval,
pilot a pinned subset in TSW, then qualify a second consumer independently.
