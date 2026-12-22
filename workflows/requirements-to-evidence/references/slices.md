# Mapping requirements to delivery slices

[Story #38](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/38) · [Owning workflow](../WORKFLOW.md)

On a reviewed requirement revision, the requirements owner derives separately observable outcomes and shared constraints. Preserve Vision → Epic → Story for work ownership. Use typed, versioned links for many-to-many coverage. Send the following scope and dependency proposal to [Agile Work Management](../../agile-work-management/WORKFLOW.md), which owns ticket creation, ordering and movement.

| Source criterion | Proposed story A, capture | Proposed story B, resume | Integration exit |
| --- | --- | --- | --- |
| REQ-01 r1 retain recovery context | AC1 store sanitized facts | AC2 restore unchanged after stop | Compare capture and resumed record |
| REQ-02 r1 display stop reason | Outside A | AC3 name cause and owner | Verify reason against checkpoint |
| NFR-01 r2 response bound | AC4 capture latency | AC5 resume latency | Verify both under the same approved workload |

A precedes B for checkpoint format. A completed → compare owned criteria and remaining integration obligations → QA keeps B and joint test open. Deferred B retains its source links and reconsideration trigger. An unmapped requirement returns to product for scope or justified exclusion. A story without a need returns to planning for rationale. If B also blocks A, stop selection and extract the shared format decision first. Only the acceptance owner can resolve the parent after complete coverage.

Acceptance references · TC-REQ-3801 · TC-REQ-3802
