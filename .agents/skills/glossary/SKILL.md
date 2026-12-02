---
name: glossary
description: Use when authoring or reviewing OpenSpec artifacts, specifications, design docs, or tasks, or when checking domain or technical terminology and wording consistency in this repository.
---

Use the repository's existing terms before creating new ones. `docs/development/Glossary.md` is the single canonical
glossary; it holds both business and technical terms in one `Term | Definition` table.

## Workflow

1. Identify the artifact being authored or reviewed: an OpenSpec proposal, design, tasks list, or delta spec.
2. Read `docs/development/Glossary.md`. For the change's domain, also read the relevant
   `openspec/specs/<capability-path>/spec.md` and `docs/development/TechnicalDesign.md`.
3. Extract the project-specific, technical, overloaded, ambiguous, or repeated concepts the artifact introduces or
   uses.
4. Compare those concepts with the existing glossary terms.
5. If an existing term looks close, ask the user which to use and wait for the answer.
6. Use the chosen term consistently in the artifact.
7. Add each genuinely new term to `docs/development/Glossary.md`.

Add terms the project defines or overloads. Do not add generic dictionary words or one-off implementation details.

## Glossary File

`docs/development/Glossary.md` uses the existing two-column table:

```markdown
| Term | Definition |
| --- | --- |
```

Write one concise sentence per definition. Put the "use when" idea in the definition's opening clause, and state what
the term is not when a nearby term could be confused. A definition describes the concept, not the rule that governs it:
never cite a rule identifier (`REQ-…`, `SCN-…`) and never restate a rule's accepted values, configuration keys or
build-failure consequences; those stay in the rule and its capability specification. Keep the file's existing
feature-area order: append a new term beside the terms it relates to, or at the end. Do not create
`glossary/business.md`, `glossary/technical.md`, or a second glossary.

## Close-Term Question

Ask before creating a new term when existing terms may fit:

```text
These glossary terms look close to "<concept>":

- `<existing-term>`: <why it may fit>
- `<another-term>`: <why it may fit>

Do you want to use one of these existing terms, or define a new term?
```

Do not proceed with a new term until the user answers, unless no plausible existing term exists.
