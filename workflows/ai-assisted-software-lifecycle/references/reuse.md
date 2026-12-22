# Evidence equivalence and selective reruns

[Story #26](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/26) · [Owning workflow](../WORKFLOW.md)

For each impacted check extend the [handoff](../templates/capability-contract.md) with original result ID and locator, producer, candidate and input digests, criteria, coverage, dependencies, environment, policy, authority, expiry and comparison time. Link the [existing matrix](../../requirements-to-evidence/templates/test-matrix-template.md). #40 maintains links, #41 supplies impact, and #42 qualifies results.

| Source and event | Comparison | Evidence owner decision and next route |
| --- | --- | --- |
| Prior result → candidate submitted | Same observed behavior, criterion, test meaning, dependencies, environment and applicable policy? | Cite original result and prove equivalence of every changed input before skipping the covered check |
| Impacted → dependency changed | Follow affected interfaces to all direct and transitive dependents. Where can unchanged behavior be demonstrated? | Reopen affected checks until a proven boundary. If coverage is unknown rerun the enclosing suite or hold for mapping |
| Technically current → protected action | Does the grant still cover this candidate, actor, time and target? | Gate owner rechecks current mandatory controls. Expired grant → retain applicable technical result and block action pending grant owner renewal |
| Rerun → new observation | Did the new result contradict a reused assumption? | Withdraw dependent reuse, record why and return the delta to impact analysis |

Example impact set A/B consume field X. C observes an independent log. Unchanged inputs reuse all three with source links. Editing only an unrelated heading preserves their exact inputs, so check the document links and skip A/B/C. Changing X reopens A/B, retaining C only with independent coverage proof. Expired release consent changes no test input, saves three technical reruns and leaves release blocked. A required fresh local run still runs.

Acceptance references · TC-REQ-2601 · TC-REQ-2602 · TC-REQ-2603 · TC-REQ-2604
