# Guard adapter protocol 1

Adapt [run-guard.sh](run-guard.sh) and [suppress-check.sh](suppress-check.sh)
in a consumer with an isolated PATH and verified pcg-binding. Use LF files.
The binding owns parsing, scanner execution and serialization. Each stage
returns zero for valid data including negative findings. Convert expected
errors into evidence. A crashed binding produces only the emergency envelope
in the runner and can never qualify a candidate.

| Stage and source | Required evidence and decision by consumer operator | Output and recovery |
| --- | --- | --- |
| plan on pinned checkout | Verify lock, policy, tool digests, head, declared roots, requested modules, base and mode against trusted invocation | Freeze ordered requests or record incomplete inputs |
| evaluate on plan | Run every applicable adapter against the same snapshot, including after a finding | Return observations or per-request tool/parse failures |
| reconcile on observations | Compare exact request keys and revisions, check findings against policy | Emit one complete report, mark missing, extra, malformed or duplicate evidence INCOMPLETE |
| render on report | Validate schema and recalculate [decision](../guidelines/CODING_GUIDELINE.md#decision) | Write selected view to supplied file and print only decision to stdout. Return failures to evidence owner |

## Discovery

Walk all tracked files under trusted roots without following escaping links.
Group by parent and stack. Map pom.xml and build.gradle or build.gradle.kts
to java, Cargo.toml to rust, pyproject.toml to python and package.json to
node. Preserve every build variant. Compare workspace declarations to found
modules. Record each approved exclusion with path, authority and reason.
Missing required roots or tools, unresolved modules or zero applicable
modules in normal mode fail closed. Expand all manifest rules per module.

Only a trusted explicit template profile replaces compilation and stack
checks with schema and mapping review, verification of all referenced assets
against the release lock and repository-wide SEC-01. Use template.SCHEMA,
template.MAPPINGS, template.ASSETS and template.SEC-01 as request keys.
Record the stack exclusions and rationale. Never infer this profile from
empty discovery or transfer its result to a product.

## Wire examples

One request (the binding supplies real immutable pins in place of labels)

```json
{"schema":1,"profile":"normal","policy":"P","head":"H","base":"B","mode":"diff","module":"lib","stack":"python","adapter":"python.SOLID-01","tool":"ast","version":"3.12.1"}
```

One observation keyed by the exact request, shown as a report with a
single check for illustration. A normal run requires the entire plan.

```json
{"schema":1,"profile":"normal","policy":"P","head":"H","base":"B","mode":"diff","scope":["lib"],"exclusions":[],"checks":[{"module":"lib","stack":"python","adapter":"python.SOLID-01","tool":"ast","version":"3.12.1","rule":"SOLID-01","status":"PASS","severity":"WARN","reason":"ADVISORY","path":"lib/port.py","line":4,"column":1,"findings":[{"code":"PORT_SIZE","count":6,"severity":"WARN"}]}],"decision":"READY"}
```

All shown fields required. Use null for full-mode base and unavailable
locations or versions, one-based coordinates otherwise. Reasons are CLEAN,
ADVISORY, VIOLATION or INCOMPLETE. Preserve findings even if incomplete.
Bind tool and feed revisions in the input lock. Include scanner provenance
per finding. Sort arrays by module, stack, rule, repository-relative POSIX
path, numeric line and column, then canonical finding JSON. Sort keys,
use compact UTF-8 JSON with LF. Exclude timestamps and volatile diagnostics.
Render the same fields in text with [PASS] or [FAIL] per check and final
decision. Allowlist sanitized metadata before logging or persistence.
Never include source excerpts, matched values or raw subprocess errors.

## CODE-03

Invoke the shared suppression template once per scoped source set. Parse
the complete head with pinned language parsers including comments and spans.
For diff mode require verified PR base and head object IDs. Intersect each
directive span with added head lines from a zero-context base-to-head diff
including renamed files. Ignore deleted lines. Full mode selects all spans.
Reject unavailable bases, undecodable sources or parse errors as INCOMPLETE.

| Parser node | Active examples |
| --- | --- |
| Java annotation including qualified name | @SuppressWarnings with single or multiline arguments |
| Rust outer and inner attributes | #[allow(...)] and #![allow(...)] including scoped lint paths and conditional allow attributes |
| Python comment tokens | # noqa with optional codes, # ruff: noqa and # flake8: noqa |
| JS/TS directive comments | eslint-disable, eslint-disable-line and eslint-disable-next-line including rule lists |

Exclude strings, docstrings, documentation examples and ordinary prose.
Deduplicate by normalized path and start coordinate across tools and modules.
Return one CODE-03 observation per request with one finding per location.
An adapter failure becomes incomplete even if no findings were returned.
