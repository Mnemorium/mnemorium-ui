// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with an API (DTO) model.
// ---------------------------------------------------------------------------
//
// WHERE: lib/data/model/api_model_class.dart
// LAYER: data
//
// WHAT BELONGS HERE
//   - Types that mirror the wire format of one external source (JSON payloads,
//     database rows, platform channel maps). One class per payload.
//   - `fromJson` / `toJson` (or `freezed` + `json_serializable`, with the
//     generated `*.g.dart` / `*.freezed.dart` files kept next to the source).
//   - Tolerant parsing: nullable fields, defaults, and explicit mapping of
//     unknown enum values.
//
// WHAT DOES NOT BELONG HERE
//   - Flutter/widget imports.
//   - Business rules or UI state.
//   - Direct network/file access — that is a service's job.
//
// RULES
//   - DTOs never reach the UI. Repositories map them into `domain/models/`
//     entities before returning.
//   - Name them after the payload, not the screen that consumes them
//     (e.g. `BookingApiModel`, `UserApiModel`).
//   - In compass_app these live in `data/services/api/model/<name>/` next to
//     the `ApiClient` that produces them.
