# Principal coding policy

The [manifest](rules.manifest.json) is authoritative. Revision 1 records the
policy and security owners' approval for #69. A consumer still approves its
own lock. Reopen affected decisions on semantic changes.

## Contract review

At candidate intake the release maintainer compares the parsed inventory
with [the epic](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/68).
Reject duplicate JSON keys, repeated IDs or normalized intents, unknown
schema, severity outside ERROR/WARN, empty fields and unmapped or placeholder
tools. Require exactly one check per (ID, java/rust/python/node), a unique
stack.ID key, named tool, observable failure, expected outcome and passing
control. Resolve against reviewed adapter specifications at handoff and
verified implementations at activation. Report every bad cell by ID and stack.
Missing owner approval, including license disposition, keeps the contract
pending with that owner. Record accepted specification and executable
qualification separately in the [trace](../workflows/requirements-to-evidence/templates/requirement-trace-template.md).

## Interpretation

Classify internal edges by resolved target. Domain can depend on pure domain
and pure standard APIs. Ports describe inward contracts. Adapters implement
ports. Classify third-party edges separately under DEP-02. Map ambiguous
resolution to incomplete evidence. Never approve a rewrite from a finding alone.

For each stack compare one function at 10 and 11 using the named metric,
and one declared port with 5 and 6 distinct public instance operations
(count overload signatures separately, omit constructors and inherited
members). The former pair passes then fails. The latter passes then warns.
The architect reviews client cohesion and other SOLID concerns separately.
A count alone cannot establish substitutability or appropriate responsibilities.

Use SPDX identifiers. Require every AND operand and at least one explicitly
selected OR alternative to be allowed. Unresolved expressions, exceptions,
missing license data, unknown severity and stale feeds are incomplete.
Use the security table as [finding severity, elapsed hours from first detection].
The package owner tracks remediation with security oversight. Never restart
the clock on a rescan. A deadline grants no grace period at the gate.

## Decision

Require a nonempty verified scope. Record approved exclusions with owner,
reason and scope separately. A mandatory check cannot be waived by risk,
reuse or exclusion. A complete check passes with zero or more WARN details.
Any ERROR finding (including suppression), missing mandatory evidence or
invalid input fails. Distinguish VIOLATION from INCOMPLETE and preserve both
when applicable. Any failure means BLOCKED (1). Complete success means
READY (0) for this candidate only.
