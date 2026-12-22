# Acceptance examples and decision oracles

[Story #39](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/39) · [Owning workflow](../WORKFLOW.md)

When criteria are proposed, the tester binds each example to a [trace](../templates/requirement-trace-template.md) revision and [matrix](../templates/test-matrix-template.md) level. Separate arithmetic, authorized action and observed result. A missing oracle returns only that decision to its owner.

For FR-002 r1, AC-FR-002-A and REQ-2104 r1 use the [risk revision](../../ai-assisted-software-lifecycle/references/defect-risk.md) and [original boundary examples](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/21). When both inputs are evidenced and no override applies, triage shall return the exact product and band.

```gherkin
Feature: Classify supported defect evidence
  @FR-002 @AC-FR-002-A @REQ-2104 @AC-REQ-2104 @TC-REQ-2104
  Scenario Outline: Adjacent reachable bands
    Given a controlled assessment without an override
    When likelihood <L> and impact <I> are recorded
    Then the score is <score> in band <band>

    Examples:
      | L | I | score | band  |
      | 1 | 4 | 4     | 1–4   |
      | 1 | 5 | 5     | 5–9   |
      | 3 | 3 | 9     | 5–9   |
      | 2 | 5 | 10    | 10–15 |
      | 3 | 5 | 15    | 10–15 |
      | 4 | 4 | 16    | 16–25 |
```

Unit design, integer inputs 1–5, zero tolerance. Reject zero and six. Retain TC-FR-002-B in #21 for unknown likelihood. At integration level the policy owner checks RISK-2105 r1 escalation on irreversible loss with likelihood unknown and RISK-2106 r1 withholding a weighted score without exposure, using their matching AC and TC IDs. Without consumer approval of dispositions, only the calculation has an oracle. A usable operator explanation requires actual user assessment. All examples here are designs.

Acceptance references · TC-TST-3901 · TC-TST-3902 · TC-TST-3903
