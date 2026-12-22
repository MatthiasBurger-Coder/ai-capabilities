# Capability contract 1.0

Complete the header for discovery. Resolve the selected dependencies before
opening the body. Bind one invocation to one scoped transition. A caller
retains its native record and links this mapping from the consumer profile.
Use the [catalog and lock records](../references/capability-catalog.md)
to bind this contract to immutable artifacts.

## Discovery header 1.0

- Stable provider-qualified ID, release and contract version:
- Kind, one-line purpose, applicable event and excluded scopes:
- Canonical owner, trusted source revision, relative entry and digest:
- Required dependencies with version constraints and relative resources:
- Optional integrations, enabling condition and offline behavior:
- Required permissions, supported environments and local policy reference:

## Invocation and handoff 1.0

Use the [transition template](transition-template.md) as the transition
payload. Supply these bindings in addition to its fields.

- Invocation and parent IDs, selected lock, caller and receiver versions:
- Typed inputs, required fields, sensitivity and redaction boundary:
- Expected output type, disposition values, evidence IDs and locators:
- Observed output or missing input, receiving owner and correlation check:

The receiver checks scope, candidate, event source, evidence references and
grants against the [ownership rules](../references/capability-ownership.md).
A malformed record, unknown required field, incompatible version or mismatched
candidate stays rejected at intake. Return errors to the producer for correction.
Absent proof leaves the guard unknown and goes to the evidence owner.
Missing permission leaves the protected target unchanged and goes to the
grant owner. Replaying a completed invocation returns its recorded outcome
without repeating a side effect. A conflicting replay requires reconciliation.

Within major version 1 only optional additions with the same default behavior
are compatible. Ignore unknown optional annotations. Changed meanings, required
fields, guards or permissions need a new major and explicit consumer migration.
Reject unsupported majors before dispatch. Retain the previous verified mapping
until both producer and receiver validate the replacement.

## Worked bindings

The examples use contract 1.0 and synthetic incident I7 at candidate C7.
The two source roots stay separate. Resolve links from the declaring file,
preserve its directory layout and check each target at the selected revision.
Never resolve a consumer-relative path from the shared installation root.

| Field | TSW diagnostic skill | AC lifecycle workflow |
| --- | --- | --- |
| Discovery | `tsw.rca`, [local entry](https://github.com/MatthiasBurger-Coder/Tiny-Swarm-World/blob/a420710d9d7bc2342e50879e60b2a3ea201c6287/.agents/skills/root-cause-analysis/SKILL.md), incident reported | `ac.lifecycle`, [workflow](../WORKFLOW.md), diagnostic report received |
| Dependency | At that pin, `references/handoff-schemas.md` and sibling `../rca-three-amigos-resolution/SKILL.md` | [Transition model](../references/transition-model.md) at the workflow pin |
| Source and event | I7 open, operator supplies sanitized reproduction R1 | I7 diagnosis pending review, receiver gets D1 from invocation D |
| Guard and evidence | Can independent observation E2 distinguish H1 from H2 for R1? E2 excludes H2 and traces H1 | Does D1 bind I7/C7 and its causal chain to R1 and E2? Yes |
| Action and authority | Analyst with scoped read access reports H1, no repair rights | Lifecycle coordinator with routing authority validates D1 and requests local resolution |
| Result, target and next route | D1 confirmed, I7 diagnosed, send to lifecycle intake L with parent D | L links D1, resolution pending, local decision owner evaluates options |

For TECH-901 follow D → L through both columns. For TECH-902 a proposed write
W after L has D1 but no operator write grant. Record W blocked, C7 unchanged,
and request that grant from the operator. If E2 is absent, return D1 to the
analyst for evidence instead. A D1 for C6 is rejected even with a write grant.
