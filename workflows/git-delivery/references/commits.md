# Commit evidence across merge strategies

[Story #55](https://github.com/MatthiasBurger-Coder/ai-capabilities/issues/55) · [Owning workflow](../WORKFLOW.md)

On commit preparation the developer verifies repository ID, full issue reference, task binding, accepted criterion links, staged delta and [local policy](repository-profiles.md). Preserve established names. Where no stricter rule applies use an English imperative subject with feat, fix, refactor, docs, test, chore, release or hotfix and a stable component scope. Reference issues neutrally, including on main.

```text
fix(cache): reject incomplete generations

Refs: example/consumer#42
Criteria: REQ-01 r1 / AC-REQ-01
```

A companion subject could be `test(cache): exercise interrupted activation` with the same references. A release commit such as `release(catalog): prepare 1.2.0` references the manifest and included issue links. Avoid automatic closure directives.

Draft → metadata checked → matching repository, scope and criteria permit publication review. Another repository's #42 blocks push. Missing metadata goes back to author. Correct unpublished owned work under local rules, or use an authorized follow-up and PR trace amendment for shared history. Never rewrite another contributor's commit.

For squash, record source SHAs A and B → PR P and reviewed tree → resulting target SHA S with the same issue and criteria in the [original trace](../../requirements-to-evidence/references/trace-links.md). Verify the integrated diff and target result rather than assuming ancestry. Missing mapping holds closure for the integrator.

Acceptance references · TC-TECH-5501 · TC-GOV-5502
