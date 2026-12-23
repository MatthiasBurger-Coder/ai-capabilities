# PCG-05 qualification record

Use one [trace](../workflows/requirements-to-evidence/templates/requirement-trace-template.md)
per issue and requirement revision. Expand each TC suffix to TC-PCG-NN-N
and its matching AC. Record actual report URI, input revision, environment,
tool lock, expected and observed ID, status, exit, reviewer and limitations.
Mark missing proof pending. Deduplicate by stack, rule, variant and scenario.

| Issue · v2 | TC suffix → requirement suffix | Evidence |
| --- | --- | --- |
| #69 | 1→2, 2→1, 3→3, 4→4 | Contract review, missing Rust cell, pending license and missing report |
| #70 | 1→2, 2→1, 3→2, 4→3, 5→4, 6→5, 7→6 | Directive matrix, repeated dual views, unavailable tool, empty profiles, advisory, diff/full and missing base |
| #71 | 1→1, 2→2, 3→3 | [32 paired cells](../guards/architecture.md) |
| #72 | 1→1, 2→1, 3→2, 4→3, 5→4 | [12 paired cells](../guards/security.md) |
| #73 | 1→1, 2→2 and 5, 3→3, 4→4, 5→5 | Timing, hosted PR, update failure, tamper and missing reference |

Count ARCH-01, CODE-01, DEP-02, OBS-01 and SEC-01 across four stacks once
within the 44 cells. Record 20 isolated failures with paired controls.
Never infer adapter results from a template scan.

| Source and event | Maintainer observation and decision | Result and recovery |
| --- | --- | --- |
| Pilot proposed | Record owner, approved host, existing resolver, clean checkout SHA, prerequisites and preparation time | Prepared or return access/tool gaps to owner |
| First integration action | Record start, manual steps and stop at local success plus pinned caller configuration | Under 600 seconds qualifies timing, otherwise revise instructions |
| PR submitted | Record URL, violating and fixed heads, matching local/hosted rule IDs, run URLs, queue and execution seconds separately | Verify required context and inability to bypass via caller edits. Missing enforcement remains pending with repository owner |
| Update requested | Corrupt one asset at same pin, try unavailable update and remove a referenced asset separately | Verify rejection, identified reference and unchanged prior active set after each attempt |
| Evidence reviewed | Link clean template run, independent acceptance, required checks and verified merged consumer revision | Route to local delivery authority or retain open criteria |
