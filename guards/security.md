# Security adapter bindings

Use the [adapter protocol](contract.md) for each module. Supply the verified
[policy](../guidelines/rules.manifest.json), inventory, tool and advisory
digests, trusted evaluation instant and prior first-seen ledger. Never use
candidate-supplied scanner exceptions. A security owner reviews scope gaps.

| Stack | DEP-01 authority → observed resolution | SEC-02 coverage alongside Trivy |
| --- | --- | --- |
| Java | Maven parent dependencyManagement or imported BOM → effective POM and resolved dependency tree. Gradle root version catalog and constraints → configuration graphs and gradle.lockfile | Supply separate Maven and Gradle resolved SBOMs including transitives. Reconcile against build output and any dependency locks. A build script scan alone is incomplete |
| Rust | Root workspace.dependencies and member inheritance → Cargo.toml, cargo metadata and Cargo.lock | cargo audit against the lock and cargo deny against [generated policy](rust/deny.toml) |
| Python | Root pyproject.toml and constraints → selected interpreter and platform lock export with exact versions and hashes | pip-audit on the resolved export including transitives |
| Node | Root pnpm catalog and overrides → package.json and pnpm-lock.yaml importer graph | pnpm audit for all importers, including JS and TS |

For a single module use its own root as authority, retaining the same
central version source or one exact declaration per package and a verified
resolution snapshot. Detect overrides even when the effective versions
match. Require declared, resolved and scanned sets to reconcile per target.
Record package identity, version, source, paths and disposition. Evaluate
license expressions for every resolved package using the [shared
interpretation](../guidelines/CODING_GUIDELINE.md#interpretation). Compare
cargo deny allow entries to the manifest before execution. Apply equivalent
duplicate-version and license checks to the other inventories. Report
wildcards and version conflicts as DEP-01. Route yanked releases to security
review as incomplete unless already prohibited by local policy.

## Evidence transitions

| Source and event | Guard and observation | Owner, result and next route |
| --- | --- | --- |
| Snapshot submitted | Does Gitleaks cover every scoped tracked blob with trusted configuration and inline bypass disabled? | Operator emits SEC-01 with detector ID and sanitized coordinates only. Discard raw matches in memory before any logs or artifacts |
| Inventory resolved | Does every required scanner identify supported inputs, fresh feeds and complete coverage? | Operator records feed timestamps, digests and package counts. Missing, stale, future, unsupported or failed scans → INCOMPLETE, refresh or restore coverage |
| Findings received | Same ecosystem, canonical package, exact version and connected advisory alias set? | Security reviewer unions aliases transitively, retains all sources and locations, earliest detection and highest rating. Preserve unrelated advisories separately |
| Results correlated | Is every source rating known? | Normalize case and apply manifest dispositions immediately. Unknowns remain INCOMPLETE alongside known violations. Send due dates to package owner and results to reconciliation |

For fixtures freeze tool binaries, evaluation clock, database snapshots
and registry responses by digest. Replay network-only audit responses via
a consumer fixture service. Isolate fixture caches from live scans. Report
replay separately from real coverage. Never upload private package data
without consumer authorization.

## PCG-04 revision 2

Cross each row with Java, Rust, Python and Node. Run each mutation separately
against a clean locked module with an allowed license, single managed
version, fresh empty advisory set and nonmatching synthetic data. Require
READY/0 for all twelve controls. Preserve each exact input and redacted report.

| Rule and TC suffix | Independent mutations and expected observations |
| --- | --- |
| DEP-01 · 3 | Forbidden license, then conflicting module version, then both. Identify each affected package and disposition, BLOCKED/1 |
| SEC-01 · 1 | Insert one generated synthetic detector match. Assert BLOCKED/1 and absence of value from both streams and retained artifacts |
| SEC-02 · 2,4,5 | MEDIUM alone passes with WARN. HIGH and CRITICAL separately block. Overlap MEDIUM and HIGH via alias → one HIGH with both sources. At age limit accept, one second later fail INCOMPLETE. Repeat with unknown rating and missing lock coverage |
