# API Contract

The client compiles its Dart models from the OpenAPI document the backend publishes for each release. This page covers
the pin, the sync pipeline, the pull request, and the recovery.

## Files

| Path                            | Role                                                                 |
| ------------------------------- | -------------------------------------------------------------------- |
| `backend/openapi.json`          | The pinned document, pretty-printed for review.                      |
| `backend/contract.json`         | Provenance: version, tag, backend commit, digests, generator pin.    |
| `lib/data/generated_api/model/` | Generated models and their `.g.dart` files. **Do not edit by hand.** |
| `script/sync_api_contract.sh`   | The only writer: `sync` pins and generates, `check` proves no drift. |
| `openapitools.json`             | Pins the generator jar the models are built with.                    |

`release_sha256` is the digest of the release bytes. `spec_sha256` is the digest of the pretty-printed copy in the
repository, so a hand edit is detectable. The manifest carries no timestamp, so a re-run is byte-identical.

## Triggers

`repository_dispatch` with `backend-contract-released`, dispatched by the backend's `contract.yml` after it attaches
`openapi.json` to a release. The payload is additive:

| Field            | Meaning                                |
| ---------------- | -------------------------------------- |
| `version`        | Release version without the `v` prefix |
| `tag`            | Release tag, for example `v0.40.8`     |
| `backend_sha`    | Commit the tag points at               |
| `openapi_url`    | Release asset URL                      |
| `openapi_sha256` | SHA-256 of the attached bytes          |

The client **ignores `openapi_url` for the download**: it derives the asset URL from `tag` and the repository named by
the `BACKEND_REPOSITORY` variable (default `Mnemorium/mnemorium`). A payload can choose a tag, never a host.

`workflow_dispatch` takes `tag` (required), `openapi_url` (optional, for a bootstrap or a fork), `openapi_sha256`
(optional) and `dry_run`.

## Checks and ordering

1. The tag matches `v<major>.<minor>.<patch>` and the document declares OpenAPI 3.1.
2. `openapi_sha256`, when supplied, matches the downloaded bytes; `info.version` equals the payload version.
3. Ordering is version plus content: equal version and equal digest is a no-op; equal version with different bytes is a
   republish; an older version is skipped unless `--force` is given.
4. `check` recomputes `spec_sha256`, regenerates from the pinned document and fails on any difference.

## Generation

`script/sync_api_contract.sh` runs the pinned wrapper (`@openapitools/openapi-generator-cli@2.44.0`) with the pinned jar
(`openapitools.json`, `7.28.0`) and the `dart-dio` generator:

- models only (`--global-property models,modelDocs=false,modelTests=false`), so no HTTP client is generated: the
  HAL-aware client is hand-written;
- `pubName=ui`, `sourceFolder=data/generated_api`, so imports are `package:ui/data/generated_api/...` and no copying or
  import rewriting is needed;
- `json_serializable`, `enumUnknownDefaultCase=true` (an unknown enum case does not break an older client) and
  `dateLibrary=core`;
- `build_runner` writes the `.g.dart` files, and `dart format` with the CI Flutter version keeps the output canonical.

The generated directory is exempt from the comment rules (`docs/development/TechnicalDesign.md`), excluded from
`flutter analyze` and filtered out of the coverage gate. `test/data/generated_api_test.dart` round-trips a HAL payload
through the models, which also proves the library compiles.

The generator labels OpenAPI 3.1 support as beta. A construct it cannot express fails the sync job, and the pin does not
move until the generator is upgraded and the models reviewed.

## The pull request

One rolling branch, `chore/sync-api-contract`, one pull request titled `chore(api): sync backend contract to <tag>`. The
body carries the version delta, the provenance, and the added and removed paths and schemas; a removal is flagged as
potentially breaking. The branch is updated in place; superseded dispatches cancel in-flight runs. The pull request is
opened with the GitHub App token, so the normal `flutter.yml` checks run, and it is never merged automatically.

## Bootstrap and recovery

The listener must be on `main` before the backend dispatches; a dispatch against a missing workflow is accepted and
dropped.

The initial pin is `v0.40.7`. That tag predates the backend's `openapi` binary, so the document was generated from the
commit that added it (`ac0f56d`); the release asset arrives with the next tag. The pin records that commit, and the
first dispatch for a newer release replaces it.

After this change merges:

1. Add `CLIENT_CONTRACT_APP_ID` and `CLIENT_CONTRACT_APP_PRIVATE_KEY` to this repository's secrets, and grant the App
   `contents: write` and `pull_requests: write` on `Mnemorium/mnemorium-ui`.
2. Confirm the backend variable `CLIENT_REPOSITORY` names this repository.
3. The next release (v0.40.8 or later) dispatches automatically and opens the first pull request. The v0.40.7 tag cannot
   be re-published: it predates the backend's `openapi` binary, which is why this pin records `ac0f56d` instead.
4. A `workflow_dispatch` for a newer tag is the rehearsal; `dry_run: true` stops before the pull request.

Recovery: a failed publication is re-run for the same tag on the backend; the client treats the repeated event as a
no-op when the bytes match, so the dispatch is safe to repeat. A failed client run can be restarted with
`gh workflow run api-contract-sync.yml -R Mnemorium/mnemorium-ui -f tag=<tag>`, and `dry_run: true` rehearses it without
a pull request.

## Local use

```sh
# Fetch, verify, pin and regenerate
script/sync_api_contract.sh sync --tag v0.40.8

# Prove the committed models match the pinned document
script/sync_api_contract.sh check

# Bootstrap or test from a local document
script/sync_api_contract.sh sync --file /tmp/openapi.json --tag v0.40.8 --backend-sha <sha>
```

The script needs `jq`, `curl`, `gh`, Node, Java 17, Flutter 3.50.1 and `sha256sum`; the dev shell provides them.
