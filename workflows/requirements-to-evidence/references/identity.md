# Requirement identity across revisions

[Story #33](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/33) · [Owning workflow](../WORKFLOW.md)

Use one immutable project namespace and locally unique ID as the canonical key. Record revision, source and date, owner, status, primary classification, secondary tags, aliases and predecessor links in the [trace](../templates/requirement-trace-template.md). Carry the key and exact revision through [handoffs](../../ai-assisted-software-lifecycle/templates/capability-contract.md). A renamed or transferred ticket is a locator update.

| Classification | Meaning and example |
| --- | --- |
| BR | Business outcome or rule, such as eligibility |
| FR | Observable behavior, such as recording a refusal |
| NFR | Measurable quality under stated load |
| AR | Structural constraint, such as isolation between tenants. Link a separate ADR only for an actual design decision |
| GR | Governance duty, such as operator consent |
| SR | Safety or security protection, such as preventing disclosure |

Classify privacy by intent. Disclosure prevention may be SR with GR as a secondary legal obligation. Retention deadlines may be GR with FR deletion behavior. Never duplicate a requirement for a second tag.

| Source and event | Guard and evidence | Maintainer action and destination |
| --- | --- | --- |
| Draft → register | Unique ID and attributed source? | Reserve identity and r1. Unclear source → retain draft and seek owner |
| Existing → edit | Does the obligation or oracle change? | Title correction keeps identity and revision with edit history. Two seconds becoming one creates r2 on the same key, retains r1 and opens impact review |
| Active → split or merge | Can each successor and affected criterion be traced? | Record reciprocal supersedes links and mapping, then retire replaced keys. Unmapped obligations stay open with owner |
| Retired → new request | Is this a reference to history? | Resolve historical revisions. Reject reassignment and allocate a fresh key for new work |

Keep FR-002 and GR-001 from [#43](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/43) through all revisions. New FR → REQ and GR → GOV illustrate the #44 dictionary. A missing new prefix decision never invalidates an existing reference.

Acceptance references · TC-REQ-3301 · TC-REQ-3302 · TC-REQ-3303 · TC-REQ-3304
