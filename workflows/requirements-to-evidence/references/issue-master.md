# English issue master and form examples

[Story #45](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/45) · [Owning workflow](../WORKFLOW.md)

Apply the [field dictionary](issue-dictionary.md) to one Markdown record. Use English for authored material, retaining literal commands, stable IDs and sanitized diagnostics verbatim. Keep an English explanation alongside foreign-language evidence. Render only relevant sections. Intake → author selects a kind and records facts → refinement owner checks the selected obligations → local gate records readiness or returns a specific question. Verification follows actual execution.

## Selection index

| Kind | Add to the common fields |
| --- | --- |
| Vision | Whose outcome, why now, evidence of value and linked epics |
| Epic | Outcome, exclusions, constituent stories and joint exit |
| Requirement | Source, authority, obligation and exception |
| Story | Actor, slice outcome, epic, dependencies and linked criteria |
| Task | Authorized action, parent, effect boundary and recovery |
| Feature | Benefit, alternatives including inaction, constraints and non-goals |
| Bug | Expected versus observed, steps, command, environment, sanitized evidence, mutation and recovery |
| RCA | Scope, competing hypotheses, evidence IDs, countertests and stop |
| Spike | Question, time limit, experiment boundary and decision exit |
| Technical Debt | Liability, carrying cost, retirement trigger and regression controls |

## Markdown master

```markdown
# [Kind or stable key] Outcome

## Intake
- Source and actor
- Problem and expected outcome
- Relevant kind prompts from the index
- Sanitized observation, separately from any hypothesis

## Refinement
- Record ID and revision, parent, affected scope and blockers
- Obligation, source authority and relevant exception
- Linked criterion, Gherkin scenario and decision oracle
- Readiness decision, unresolved question, owner and next action

## Delivery
- Selected slice, implementation revision, controls and rollback
- Test matrix pointer, actual results, limits and acceptance owner
```

Use [slice links](slices.md), [example mapping](example-mapping.md), [trace](../templates/requirement-trace-template.md) and [test matrix](../templates/test-matrix-template.md). Only the problem and expected outcome are common required intake fields. An observation never becomes a future obligation by editing its text. Append proposed responses and unconfirmed explanations separately.

### Definition of Ready — Three Amigos

- [ ] Product / Requirements confirms outcome, scope, exclusions and source.
- [ ] Development examines feasibility, boundaries, dependencies and reuse.
- [ ] Testing / QA specifies observable results, failures, boundaries and evidence.
- [ ] Governance / Compliance assesses security, privacy, audit and policy or documents why inapplicable.

Record actual contributors and decision authority under [local review rules](../../ai-assisted-software-lifecycle/WORKFLOW.md#review-selection). Governance is cross-cutting. Readiness supplies no completion evidence.

## Rendered intake examples

**[Bug] Installer stops without a reason.** Operator on WSL2 Ubuntu 26.04.1 runs a setup preview against a disposable missing configuration. Observed `failed_to_verify`. Expected a safe reason before mutation. No write occurred. A permission fault is a hypothesis. See BUG-01 below. For unknown recurrence reference [TC-FR-002-B](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21) and [draft trace](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43) without redefining that test.

**[Feature] Resume without repeated input.** Operator wants the saved command after a stop. Compare a local checkpoint with re-entry or remote storage. Exclude export and automatic execution. REQ-01 covers display only.

**[Story] Display the saved command.** Under the recovery epic, implement the preceding feature's REQ-01 r1 after sanitized capture. AC-REQ-01 checks display on resume. Permission to execute remains a separate decision.

In TSW, map workflow and command to reproduction, runtime and versions to environment, live mutation to safety, and recovery to the next owner. Map feature operator outcome to problem and expected outcome, boundary to constraints and alternatives to the feature prompt. Keep the existing consumer forms.

## Form adaptations

Each YAML block illustrates a separate consumer form. Project the same dictionary and index for other kinds. Forms collect inputs. Cross-ticket identity checks, progressive sections, semantic review, evidence verification and authorization need consumer workflow support.

```yaml
name: Bug
description: Report a failure
title: "[Bug] "
body:
  - type: textarea
    id: problem
    attributes:
      label: Problem and expected outcome
      description: Describe the actor, problem and observable result. Exclude secrets.
    validations:
      required: true
  - type: textarea
    id: context
    attributes:
      label: Reproduction, environment and sanitized observation
      description: Supply known facts only. Preserve sanitized diagnostics.
```

```yaml
name: Feature
description: Suggest an outcome
title: "[Feature] "
body:
  - type: textarea
    id: problem
    attributes:
      label: Problem and expected outcome
      description: Describe the actor, problem and observable result. Exclude secrets.
    validations:
      required: true
  - type: textarea
    id: context
    attributes:
      label: Alternatives, affected boundary and non-goals
      description: Supply known facts only. Preserve sanitized diagnostics.
```

## Example library

The following are complete example obligations and test designs, independent of execution. Select one applicable record at a time. Use an event for a trigger, “While” for a maintained state, “Where” for an optional capability, “If a fault occurs, then” for a fault and an unconditional statement for an invariant.

### REQ-01 · Requirement · Preserve a checkpoint

REQ-01 r1 · When the operator resumes the same task, the form shall display the saved command.

```gherkin
Feature: Preserve a checkpoint
  @REQ-01 @AC-REQ-01 @TC-REQ-01
  Scenario: Preserve a checkpoint
    Given an operator has supplied a recovery command
    When the operator resumes the same task
    Then the form must display the saved command
```

### NFR-01 · Requirement · Bound response time

NFR-01 r1 · When the client records 100 responses at that load, the service shall return every response within 2 seconds.

```gherkin
Feature: Bound response time
  @NFR-01 @AC-NFR-01 @TC-NFR-01
  Scenario: Bound response time
    Given fixture D3 requires a maximum of 2 seconds at 20 concurrent users
    When the client records 100 responses at that load
    Then the service must return every response within 2 seconds
```

### CHREQ-01 · Story · Change the target

CHREQ-01 r1 · When the owner tightens its latency target, the tracker shall retain the previous revision.

```gherkin
Feature: Change the target
  @CHREQ-01 @AC-CHREQ-01 @TC-CHREQ-01
  Scenario: Change the target
    Given requirement Q1 has an active revision
    When the owner tightens its latency target
    Then the tracker must retain the previous revision
```

### DEP-01 · Task · Retire an obsolete field

DEP-01 r1 · When the maintainer requests removal, the compatibility gate shall block removal.

```gherkin
Feature: Retire an obsolete field
  @DEP-01 @AC-DEP-01 @TC-DEP-01
  Scenario: Retire an obsolete field
    Given the old field has an active consumer
    When the maintainer requests removal
    Then the compatibility gate must block removal
```

### BUG-01 · Bug · Show the failure reason

BUG-01 r1 · When the installer cannot read its configuration, the console shall show a configuration access error.

```gherkin
Feature: Show the failure reason
  @BUG-01 @AC-BUG-01 @TC-BUG-01
  Scenario: Show the failure reason
    Given the sanitized observation is `failed_to_verify` without a reason
    When the installer cannot read its configuration
    Then the console must show a configuration access error
```

### FIX-01 · Task · Handle missing configuration

FIX-01 r1 · When the installer checks prerequisites, the installer shall stop before mutation.

```gherkin
Feature: Handle missing configuration
  @FIX-01 @AC-FIX-01 @TC-FIX-01
  Scenario: Handle missing configuration
    Given a configuration path is absent
    When the installer checks prerequisites
    Then the installer must stop before mutation
```

### HOT-01 · Bug · Contain repeated writes

HOT-01 r1 · When a retry requests a write, the dispatcher shall refuse the write.

```gherkin
Feature: Contain repeated writes
  @HOT-01 @AC-HOT-01 @TC-HOT-01
  Scenario: Contain repeated writes
    Given an incident owner has approved a temporary freeze
    When a retry requests a write
    Then the dispatcher must refuse the write
```

### RCA-01 · RCA · Distinguish a stale mapping

RCA-01 r1 · When the final countertest cannot distinguish them, the analyst shall record an inconclusive outcome.

```gherkin
Feature: Distinguish a stale mapping
  @RCA-01 @AC-RCA-01 @TC-RCA-01
  Scenario: Distinguish a stale mapping
    Given two mechanisms remain plausible
    When the final countertest cannot distinguish them
    Then the analyst must record an inconclusive outcome
```

### SEC-01 · Requirement · Restrict access

SEC-01 r1 · When the caller requests the private report, the service shall deny access.

```gherkin
Feature: Restrict access
  @SEC-01 @AC-SEC-01 @TC-SEC-01
  Scenario: Restrict access
    Given the caller lacks read rights
    When the caller requests the private report
    Then the service must deny access
```

### GOV-01 · Requirement · Keep a veto active

GOV-01 r1 · When the review reaches consensus, the local gate shall withhold implementation approval.

```gherkin
Feature: Keep a veto active
  @GOV-01 @AC-GOV-01 @TC-GOV-01
  Scenario: Keep a veto active
    Given an operator veto is open
    When the review reaches consensus
    Then the local gate must withhold implementation approval
```

### PRIV-01 · Feature · Hide personal data

PRIV-01 r1 · When the operator exports a diagnostic summary, the exporter shall omit the personal address.

```gherkin
Feature: Hide personal data
  @PRIV-01 @AC-PRIV-01 @TC-PRIV-01
  Scenario: Hide personal data
    Given the source includes a personal address
    When the operator exports a diagnostic summary
    Then the exporter must omit the personal address
```

### RISK-01 · Story · Escalate irreversible harm

RISK-01 r1 · When triage receives the case without likelihood evidence, the coordinator shall notify the data owner immediately.

```gherkin
Feature: Escalate irreversible harm
  @RISK-01 @AC-RISK-01 @TC-RISK-01
  Scenario: Escalate irreversible harm
    Given data loss is credible
    When triage receives the case without likelihood evidence
    Then the coordinator must notify the data owner immediately
```

### ADR-01 · Task · Record the selected boundary

ADR-01 r1 · When the architect selects local storage, the decision record shall identify the rejected alternative.

```gherkin
Feature: Record the selected boundary
  @ADR-01 @AC-ADR-01 @TC-ADR-01
  Scenario: Record the selected boundary
    Given two storage designs were evaluated
    When the architect selects local storage
    Then the decision record must identify the rejected alternative
```

### TECH-01 · Task · Pin the adapter

TECH-01 r1 · When the offline adapter finds only revision one, the adapter shall reject substitution.

```gherkin
Feature: Pin the adapter
  @TECH-01 @AC-TECH-01 @TC-TECH-01
  Scenario: Pin the adapter
    Given a lock selects revision two
    When the offline adapter finds only revision one
    Then the adapter must reject substitution
```

### REF-01 · Task · Preserve behavior

REF-01 r1 · When the verifier compares the responses, the revised adapter shall return the original status code.

```gherkin
Feature: Preserve behavior
  @REF-01 @AC-REF-01 @TC-REF-01
  Scenario: Preserve behavior
    Given fixture F supplies the same input before and after refactoring
    When the verifier compares the responses
    Then the revised adapter must return the original status code
```

### DEBT-01 · Technical Debt · Expose a stalled migration

DEBT-01 r1 · When the review date passes without removal, the backlog shall flag the adapter for reassessment.

```gherkin
Feature: Expose a stalled migration
  @DEBT-01 @AC-DEBT-01 @TC-DEBT-01
  Scenario: Expose a stalled migration
    Given a temporary adapter has an expiry date
    When the review date passes without removal
    Then the backlog must flag the adapter for reassessment
```

### OPS-01 · Task · Observe recovery

OPS-01 r1 · When the operator completes rollback, the status view shall show the restored revision.

```gherkin
Feature: Observe recovery
  @OPS-01 @AC-OPS-01 @TC-OPS-01
  Scenario: Observe recovery
    Given the prior revision is verified
    When the operator completes rollback
    Then the status view must show the restored revision
```

### TST-01 · Task · Cover missing consent

TST-01 r1 · When the negative case runs, the harness shall record zero write calls.

```gherkin
Feature: Cover missing consent
  @TST-01 @AC-TST-01 @TC-TST-01
  Scenario: Cover missing consent
    Given the test fixture has no operator consent
    When the negative case runs
    Then the harness must record zero write calls
```

### DOC-01 · Task · Explain a stop

DOC-01 r1 · When an operator follows the budget stop link, the guide shall identify the resumption owner.

```gherkin
Feature: Explain a stop
  @DOC-01 @AC-DOC-01 @TC-DOC-01
  Scenario: Explain a stop
    Given the user guide includes a recovery section
    When an operator follows the budget stop link
    Then the guide must identify the resumption owner
```

### SPIKE-01 · Spike · Bound the experiment

SPIKE-01 r1 · When the hour ends without a clear winner, the investigator shall report an unresolved choice.

```gherkin
Feature: Bound the experiment
  @SPIKE-01 @AC-SPIKE-01 @TC-SPIKE-01
  Scenario: Bound the experiment
    Given the owner allows one hour for comparing two options
    When the hour ends without a clear winner
    Then the investigator must report an unresolved choice
```

Acceptance references · TC-DOC-4501 · TC-DOC-4502 · TC-DOC-4503
