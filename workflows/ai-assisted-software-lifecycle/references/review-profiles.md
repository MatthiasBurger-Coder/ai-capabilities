# Review profiles and worked decisions

Apply [R1–R6](../WORKFLOW.md#review-selection) with the
[versioned handoff](../templates/capability-contract.md). These examples use
[CAP-01](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7#issuecomment-7946602691)
snapshots. Recheck the local sources at adoption.

## Source and rule map

| Origin | Existing rule retained | Binding to the lifecycle |
| --- | --- | --- |
| [TSW readiness](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/a420710d9d7bc2342e50879e60b2a3ea201c6287/.agents/skills/three-amigos-requirement-gatekeeper/workflow.md) | Requirements, system architecture, Python automation and testing contributions, conditional UI review and local completion checks | R1/R5/R6 preserve separate readiness and issue evidence decisions |
| [CG gate](https://github.com/MatthiasBurger-Coder/Cognitive-Gateway/blob/2bbe67e1e4bba4d99b78a78b9bcf6db5ae6317ec/.agents/skills/three-amigos-requirement-gatekeeper/SKILL.md) | Independent business/product analyst, architect/senior developer and tester/QA investigations followed by cross-checks, claim ledger, examples and delivery proof | R1/R5/R6 return each claim to its local acceptance owner |
| [TSW repair](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/a420710d9d7bc2342e50879e60b2a3ea201c6287/.agents/skills/rca-three-amigos-resolution/SKILL.md) and [CG repair](https://github.com/MatthiasBurger-Coder/Cognitive-Gateway/blob/2bbe67e1e4bba4d99b78a78b9bcf6db5ae6317ec/.agents/skills/rca-three-amigos-resolution/SKILL.md) | Each requires independent Solution Architect, Implementation Engineer and Quality & Risk Engineer contributions. Retain each local eligibility, agreement, retry, regression, repair and rollback gate | R3 passes causal IDs and risk into one local decision. R2 extends unresolved impact only |
| [Five Amigos](../../five-amigos-round-table/WORKFLOW.md) at AC e1c4688 | Existing assignments, independent findings, reconciliation and recommendation | R2/R4 add selection reasons, cumulative cost and return route to the [report](../../five-amigos-round-table/templates/report-template.md) |

## Worked records

Illustrative inputs only. One author models all perspectives. No independent
contributor, user acceptance, consumer adoption or actual model usage is claimed.
Each cell starts with R1 and retains local authority at R6.

| Question | TSW | CG |
| --- | --- | --- |
| Bounded requirement (REQ-1201) | CLI wording W1, no UI change. R5 reuses [T1](#reuse-record) and skips a second panel | Catalog label L1. R5 reuses [C1](#reuse-record) including its example mapping |
| Confirmed incident (GOV-1205) | D1 links a wrong path to E1/E2, risk of lost configuration. R3 sends D1 and write veto to TSW resolution | D2 links stale mapping to E3/E4, risk of wrong dispatch. R3 passes D2 to CG resolution with release hold |
| Direct material change | New operator recovery journey → R4 on usability | New cross-project catalog schema → R4 on compatibility |
| Disputed decision | Repeated lookup failure after Three Amigos reconciliation → R2 on operator impact in F1 below. TSW operator retains export veto | Same failure after CG reconciliation → R2 on data scope in F1. CG data owner retains disclosure veto |

### Reuse record

T1 covers W1 criterion W-text at revision t1 on native Linux under policy P1,
with four contributions and transcript E5. C1 covers L1 criterion L-text at
revision c1 on the offline catalog under P2, with three independent entries
and cross-check E6. In the example each repeated request has identical scope,
criteria, revision, environment, policy and current evidence. Record actual
contributor identities and independence at execution. If t2 adds a UI label,
reopen UI applicability and affected text checks. Retain the CLI observation
only after proving unchanged code and environment against t2. A changed P2
reopens each affected claim even with identical bytes.

### F1 disputed proposal, report walkthrough

Scope is recovery after lookup failure. Proposal v1 automatically uploads an
incident to obtain advice. The following initial positions precede discussion.
The user perspective is a hypothesis.

| Finding | Initial assessment and basis | Cross-review response | Position on v2 |
| --- | --- | --- | --- |
| RE-1 | Preserve context once, operator scenario U1 suggests automatic reuse | ARCH-1 shows reuse can stay local, remove upload requirement | support |
| TEST-1 | Offline trace E7 lacks acknowledgement, require failure test | USER-1 identifies repeated prompts, add a prompt count check | support |
| DEV-1 | Retry queue could recover E7, duplicate sends remain possible | TEST-1 needs deterministic offline results, drop queued export | support |
| ARCH-1 | Local data policy P3 requires disclosure consent, block v1 | DEV-1 shows delayed writes can escape the session, keep local storage | support |
| USER-1 | U1 suggests automatic help saves re-entry, uncertain on consent | RE-1 preserves context, accept a visible local resume option as a hypothesis | support |

E7 contradicts the assumption that recovery needs online advice. U1 requires
continuity, and P3 forbids unapproved disclosure. Choose v2 local resume with
optional separately approved export. All five recommend v2. Under GR-001-A
implementation remains **blocked** pending the originating operator or data
owner's review of the disabled-export trace. Under GR-001-B a recorded veto
resolution with that trace returns to R6 for a fresh local decision.

For REQ-1204 the example review owner allows three rounds and 1,200 tokens.
Local policy permits two and 900. Three Amigos uses 500, F1 consumes 400
on the revised proposal. At zero remaining, decline another call and send
the unresolved disclosure objection to the gate owner with the original counters.

Attach the decision, implementation revision, verification and subsequent
regressions to F1 when observed. An authorized consumer may share a scoped
reference to a verified lesson with CG or retrieve one and repeat the reuse
check. With CG disabled, E7, R1–R6 and both vetoes still apply locally.
