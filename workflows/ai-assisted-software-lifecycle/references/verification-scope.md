# Risk inputs and verification coverage

[Story #25](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/25) · [Owning workflow](../WORKFLOW.md)

When [defect](defect-risk.md) or [option](option-assessment.md) assessment changes, the QA owner sends its revision, disposition, uncertainty, reversibility, affected contracts, mandatory gates and [remaining allowance](budget.md) to [R1–R6](../WORKFLOW.md#review-selection). Capture the matched rule and prior [applicable findings](reuse.md) once. Pass risk, review ID, open vetoes, affected check IDs and missing decisions to issue enrichment. Never reduce a local gate to fit a budget.

| Evidence scope | Minimum question for the [test matrix](../../requirements-to-evidence/templates/test-matrix-template.md) | Result and recovery |
| --- | --- | --- |
| Monitor, defer or reject | Is disposition sourced, time-limited where required and observable? | Record rationale and trigger. No implementation pass |
| Bounded plan or delivery | Unit or document check for each criterion, regression for changed behavior | R5 example W1 text check from [profiles](review-profiles.md) retains four TSW roles. CG label example retains combined architecture/development and cross-checks |
| Alternative or experiment | Verify bounds, stop condition and restoration in isolation | Return measured options to product owner at limit |
| Cross-project migration | Contract, integration, recovery, journey and required real acceptance | R4 review of changed recovery flow with simulated Key User → hypothesis only, release awaits actual authorized user |
| Contain, investigate or escalate | Failure reproduction, independent countertest, causal regression and operational recovery | Disputed incident follows R3 and R2 under local agreement rules. [F1](review-profiles.md) consensus leaves veto intact until its owner resolves it |

On insufficient evidence return the affected criterion for refinement or execution. Only the local gate can record acceptance after the required observations.

Acceptance references · TC-GOV-2501 · TC-GOV-2502 · TC-GOV-2503
