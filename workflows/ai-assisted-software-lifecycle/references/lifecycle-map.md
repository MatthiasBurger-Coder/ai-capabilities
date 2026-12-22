# Lifecycle coverage and feedback

[Story #19](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/19) · [Owning workflow](../WORKFLOW.md)

Use the [transition model](transition-model.md) and [work record](../templates/work-record-template.md) at the candidate revision. This crosswalk locates decisions in the existing flow at [AC c4c46dd](https://github.com/MatthiasBurger-Coder/ai-capabilities/tree/c4c46ddda274134c33b44b029df7657ece180213). It builds on the [CAP inventory](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/7#issuecomment-7946602691).

| Area and disposition | Source and event | Question and evidence | Authority and action | Result, destination and recovery |
| --- | --- | --- | --- | --- |
| Requirements, reuse | Need reported or changed | Whose outcome and obligation? Source, examples and current behavior | Product owner decides intent through [requirement development](../../requirements-to-evidence/WORKFLOW.md) | Scoped criteria → assessment. Unknown → clarify with source |
| Review and design, extend | Criteria available or assumption challenged | Is risk material? Profile, dependency edges and prior decisions | Assessment owner routes questions via [review selection](../WORKFLOW.md#review-selection) and [design](../../architecture-design/WORKFLOW.md) | Decided scope → plan. Veto → originating gate |
| Development, extend | Slice selected | Are authority, dependencies and recovery adequate? Ticket, candidate and change scope | Delivery owner binds work through [agile flow](../../agile-work-management/WORKFLOW.md) | Candidate → verification. Collision → retain work and reconcile |
| Testing and QA, reuse | Candidate submitted | Do current observations cover acceptance? Trace and test matrix | QA owner qualifies each result | Qualified scope → release assessment. Failure → diagnose or revise |
| Deployment, local only | Release requested | Are exact target, release grant, checks and rollback ready? Consumer policy and revision | Release authority permits or withholds deployment | Observed rollout → monitor. Failure → authorized recovery, unknown → reconcile |
| Maintenance, missing shared triage | Monitoring or incident challenges a decision | Which assumption first became false? Compare signal, baseline, trace and change history | Service owner contains within authority and refers to assessment owner | Reopen earliest affected guard. Missing signal → bounded collection, preserve exposure limits |

## Vision coverage and conflict

For [#17](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/17), product owns purpose and necessity, requirements owns traceability, release management owns delivery, operations selects diagnosis, the local gate owns review, AC maintainers own reusable definitions, the budget owner governs economics and the service owner validates learning. Each action owner records accountability. Git maintainers own integration and recovery. The open triage gap goes to #20 and #21.

If monitoring refutes an accepted capacity assumption, operations links the observed load to the design record. The assessment owner reopens design before rerunning dependent tests. Reopen requirements first if the promised workload itself changed.

Compare [TSW push rules](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/057ec923cf07f9596328a1d49c470fde2977f3f3/AGENTS.md) with [CG verification](https://github.com/MatthiasBurger-Coder/Cognitive-Gateway/blob/5b798d5493e20a005d237d3bee12b34604540397/AGENTS.md). Local suite selection cannot satisfy a separate required merge gate by implication. If a shared [completion assessment](../WORKFLOW.md#evidence-and-completion) and a consumer release rule disagree, the consumer release owner reconciles both records under [precedence](capability-ownership.md#resolve-conflicts-before-adoption). Hold release, retain valid QA results and avoid a second release rule.

Acceptance references · TC-DOC-1901 · TC-DOC-1902
