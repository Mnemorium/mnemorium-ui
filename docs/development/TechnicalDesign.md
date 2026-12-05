# Technical Design Document

## Purpose

This document is the rulebook for `script/rule_enforcer.sh`. Rules here are written to be cited and checked. The
rulebook holds only the rules the enforcer implements; a rule that carries no check does not belong here.

---

## How this document is extended

The numbered rules form one table under a normative `##` heading. The two sections before the first normative one —
`Purpose` and this one — are process material: they carry no rule. A section's rows name the rule, its section, its
statement and the check that enforces it. Numbers are append-only and never reused.

---

## Code Style

### Comment rules

Comments are limited to a closed allowlist so prose cannot drift away from the code. A file that carries only a
placeholder block and no code is scaffolding, not source, and is left untouched.

| ID             | Section           | Rule                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | More info                                                 | Enforced by          |
| -------------- | ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------- | -------------------- |
| `STY-DART-001` | Comments          | A Dart comment is one of the allowlisted forms: a `///` file header or documentation comment, a `// proves: SCN-…` line, an AAA marker (`// Arrange`, `// Act`, `// Assert`, `// Act & Assert`), a `// TODO`/`// TODO(owner):` note, a `// important:` note whose reason continues on following `//` lines, a `// <collection>/<step>` Figma variable reference, or a licence header line. Any other `//`, `////`, `/** */` or `/* */` comment is a finding.              | [§ Comments and file headers](#comments-and-file-headers) | `check_sty_dart_001` |
| `STY-DART-002` | Comments          | Every Dart file that carries code opens with one brief `///` header that explains the file and names no rule: a missing header or a header citing a rule ID is a finding.                                                                                                                                                                                                                                                                                                 | [§ Comments and file headers](#comments-and-file-headers) | `check_sty_dart_002` |
| `STY-DART-003` | Repository naming | A concrete repository is never named `<Contract>Impl`: `Impl` is not a production suffix and does not say which data source the repository adapts. A repository that adapts a named HTTP API lives in `lib/data/repositories/` as `<Contract>Api` in `<contract>_api.dart`, the contract lives in `lib/domain/repositories/` as `<Contract>Repository`, tests and dependency injection use the concrete name, and documentation and comments describe no `...Impl` class. | [§ Repository API naming](#repository-api-naming)         | `check_sty_dart_003` |

### Comments and file headers

A Dart file that carries code opens with one `///` header above its imports, and above a `library` directive when one is
present. The header is a short paragraph that says what the file is for; it names no rule ID and no scenario ID, because
a rule citation inside a header drifts from the rulebook row that is the citation's source of truth. A licence block may
precede the header.

Dart uses `///` for documentation, so a `///` comment on a library, class, member or top-level declaration is allowed;
the header is the first such block. Everything else a `//` comment may say is a marker:

| Marker                                                 | Meaning                                                                                                                      |
| ------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------- |
| `// proves: SCN-…`                                     | Sits above a test's first attribute and names the scenario the test proves.                                                  |
| `// Arrange`, `// Act`, `// Assert`, `// Act & Assert` | The AAA section of a test. The marker is a single line; a multi-line explanation uses a `// important:` note instead.        |
| `// TODO` or `// TODO(owner): …`                       | Known follow-up work. The reason may continue on following `//` lines.                                                       |
| `// important: <reason>`                               | A non-obvious decision a reader cannot infer from the code. The reason is required and may continue on following `//` lines. |
| `// <collection>/<step>`                               | A Figma variable reference such as `// n/300`, keeping a primitive tied to its design source.                                |

A `// important:` note may cite a rule or requirement ID; the header may not. Plain prose comments (`// this does X`),
`////`, `/** */`, `/* */` and `//!` have no allowed form: the marker list is closed. A continuation line is allowed only
when the contiguous comment run it belongs to carries a `// important:` or `// TODO` marker.

`rule/sty-dart-001.yml` extracts every comment the allowlist rejects, and `check_sty_dart_001` decides the
continuation-line case with the file in hand. `rule/sty-dart-002.yml` reports a header that cites a rule, and
`check_sty_dart_002` requires the header itself. Both checks skip a scaffold file that holds only a placeholder comment
block and no code.

Generated Dart under `lib/data/model/api/` is exempt from both rules: the OpenAPI generator owns those comments
(including the `*.g.dart` files), and rewriting them would make the committed models drift from the generator.
`script/sync_api_contract.sh` regenerates and formats the directory, and both checks skip it by path.

### Repository API naming

A repository contract lives in `lib/domain/repositories/` and is named `<Contract>Repository` (for example
`SetupRepository`). A concrete repository is never named `<Contract>Impl`: `Impl` does not say which data source the
repository adapts. A repository that adapts a named HTTP API lives in `lib/data/repositories/` as `<Contract>Api` in
`<contract>_api.dart` (for example `SetupRepositoryApi` in `setup_repository_api.dart`); a repository over another
source names that source instead (`Local`, `Cache`, and so on). Tests and dependency injection use the concrete name,
and documentation and comments describe no implementation-suffixed class.
