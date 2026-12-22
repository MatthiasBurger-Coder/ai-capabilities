# Issue fields and embedded records

[Story #44](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/44) · [Owning workflow](../WORKFLOW.md)

Dictionary 1.0 extends [stable identity](identity.md), the [handoff](../../ai-assisted-software-lifecycle/templates/capability-contract.md) and [planning record](../../agile-work-management/templates/planning-record-template.md). Incoming source → author maps fields without overwriting originals → responsible owner checks required stage data → proceed to rendering or return only missing fields to their source. A proposal never changes a decision.

| Field and format | Source and update authority | First required stage and unknown treatment |
| --- | --- | --- |
| Repository ID, issue node ID, number, URL and state | GitHub readback only | Publication, pending while drafting |
| Kind, title, outcome and exclusions as text | Requester input, product owner confirms | Intake, mark unconfirmed intent |
| Source URI, revision and attributed excerpt | Author links original, source owner corrects | Intake, unknown provenance blocks reliance |
| Parent and blockers as typed ID lists | Coordinator proposes, planning owner validates | Refinement, distinguish unknown from confirmed empty |
| Specification key, revision and criteria IDs | Requirement owner maintains source and oracle | Readiness, missing oracle holds affected work |
| Risk, scope and suggested route | Analyst derives from linked assessment | Selection, unresolved is provisional |
| Decision, responsible owner and next action with trigger | Actual authority records disposition and assignee | Every handoff, missing authority blocks protected action |
| Candidate, check, status and evidence URI | Verifier supplies observation, acceptance owner decides | Completion, missing observation stays NOT_RUN |

## Issue kinds

Use the kind or existing project key in brackets followed by a short outcome. The examples describe permitted relationships.

| Kind and title example | Purpose and links |
| --- | --- |
| [Vision] Reduce repeated intake | Direction, groups epics |
| [Epic] Qualify recovery | Outcome grouping under vision, contains stories |
| [Requirement] Preserve operator input | Obligation from need, realized by stories |
| [Story] Resume one case | User slice under epic, links criteria and tasks |
| [Task] Check recovery | Bounded activity under story or bug |
| [Feature] Add resume option | Proposed behavior serving requirement, split into stories |
| [Bug] Resume loses context | Deviation against criterion, links fix and regression |
| [RCA] Investigate recurring loss | Independently owned diagnosis of linked incidents |
| [Spike] Compare storage options | Timeboxed uncertainty for a decision |
| [Technical Debt] Retire duplicate mapping | Existing liability linked to component, risk and repayment task |

## Specification keys

Allocate within namespace as `PREFIX-<NN>` with at least two zero-padded digits. A requirement category is independent of the issue kind. Allocate before selecting detail or rendering.

| Host issue or section | Prefix and responsibility |
| --- | --- |
| Requirement or feature | REQ functional behavior, NFR quality, CHREQ change request, DEP deprecation/removal |
| Bug and resolution | BUG observation, FIX correction, HOT emergency mitigation, RCA cause investigation |
| Protection in any affected issue | SEC security, GOV governance, PRIV privacy, RISK mitigation |
| Task or debt | ADR recorded design decision, TECH enabler, REF refactor, DEBT liability, OPS operation |
| Verification, documentation or spike | TST check, DOC documentation, SPIKE bounded research |

Example BUG-01 missing explanation → embedded RCA-01 unreadable configuration → FIX-01 display reason → TST-01 verify sanitized message. Keep REQ-01 in the same issue for a bounded change. Split only for independent ownership, lifecycle, access restrictions or reusable investigation scope. TST-01 exists even before a form is chosen.

Keep GitHub #21, SDLC-03 and [FR-002 r1](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43) distinct. Likewise #44 retains RE-13 when a requirement is revised. CAP keys and prior AC links stay stable. Map a legacy [TSW #566](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/issues/566) observation by linking the original issue and fixture revision as source. Preserve its number and local evidence, without copying operational data or assigning a replacement ID.

Acceptance references · TC-REQ-4401 · TC-REQ-4402 · TC-REQ-4403
