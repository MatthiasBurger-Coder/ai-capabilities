# Architecture adapter bindings and paired fixtures

For each [request](contract.md) resolve production roots and layer patterns
from trusted module configuration. Require coverage of all production files,
unambiguous layer ownership and resolved edges including aliases, reexports
and generated imports. Fail incomplete on blind spots, empty discovery or
missing required layers. Evaluate direct edges. Derive external runtime
identities from resolved artifacts, including undeclared imports. Supplement
pattern checks for platform I/O and edges missed by syntax alone. Compare
configuration to the [manifest](../guidelines/rules.manifest.json) before use.

| Stack | Consumer binding and mapping |
| --- | --- |
| Java 21+ | Import only production bytecode in [ArchUnit](java/ArchitectureTest.java). Use the JDK module inventory to distinguish platform packages from external jars. Run JUnit 5 with ArchUnit through Maven Surefire and Gradle useJUnitPlatform separately. Bind [Checkstyle](java/checkstyle.xml) to CODE-01 and [PMD](java/pmd.xml) to CODE-02 in both builds. |
| Rust | Inherit [workspace lints](rust/Cargo.toml), supply [Clippy limits](rust/clippy.toml) and check every target and supported feature set. Map cognitive_complexity, unwrap_used and print_stdout to CODE-01, CODE-02 and OBS-01. Join cargo metadata package IDs with compiler-resolved use paths and qualified expressions under [boundaries](rust/boundaries.json). Check both crate and intra-crate edges. |
| Python | Expand [import-linter](python/.importlinter) with every external top-level distribution name and non-adapter source. Use [Ruff](python/ruff.toml) C901, E722/S110 and T201 respectively for CODE-01, CODE-02 and OBS-01. |
| Node | Resolve tsconfig aliases and package exports for both JS and TS with [dependency-cruiser](node/.dependency-cruiser.cjs). Map [ESLint](node/eslint.config.mjs) complexity, empty catches and no-console respectively to CODE-01, CODE-02 and OBS-01. |

Keep PLR0912 and max-depth as supplemental observations outside the shared
decision unless local policy requires them. Use parser evidence for empty
handlers missed by lint defaults. For SOLID-01 inspect Java interface
methods via JavaParser, Rust trait functions with receivers via syn, Python
Protocol or ABC public instance methods via ast and JS class or TS interface
method declarations via the TypeScript compiler. Apply the [counting
limits and review boundary](../guidelines/CODING_GUIDELINE.md#interpretation).

## PCG-03 revision 2

Cross each row with all four stacks. Repeat Java for Maven and Gradle and
Node for JS and TS under the same cell IDs. Start with a complete clean
module, change one site only and restore the control. Retain both reports
and tool versions. Controls require READY/0. For each mutation assert the
manifest outcome and exact ID, no unrelated finding and the policy exit.

| TC suffix | Rule | Mutation → control |
| --- | --- | --- |
| 1/2 | ARCH-01 | Domain imports application service → domain value |
| 1/2 | CODE-01 | Measured complexity 11 → 10 using independent branches |
| 1/2 | DEP-02 | Application references an allowed, managed library → move use behind adapter |
| 1/2 | OBS-01 | System.out, println!, print or console.log → logging port |
| 3 | ARCH-02 | Application imports concrete adapter → port |
| 3 | SOLID-01 | Six port operations → five |
| 3 | CODE-02 | Empty catch, unwrap or except Exception: pass → propagate |
| 3 | CODE-03 | One [active directive](contract.md#code-03) → remove it. Consume shared results only |
