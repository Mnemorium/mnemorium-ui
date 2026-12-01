// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with a domain model.
// ---------------------------------------------------------------------------
//
// WHERE: lib/domain/models/model_name.dart
// LAYER: domain
//
// WHAT BELONGS HERE
//   - Immutable business entities shared by the data and UI layers
//     (`Destination`, `Booking`, `User`, `ItineraryConfig`, ...).
//   - Value objects and enums that describe the problem domain.
//   - Small, pure helpers on those types (formatting, comparisons, derived
//     values) as long as they need no Flutter or I/O.
//   - In compass_app: one folder per model, e.g.
//     `domain/models/destination/destination.dart`, with `freezed` and
//     `json_serializable` generating the `.freezed.dart` / `.g.dart` siblings.
//
// WHAT DOES NOT BELONG HERE
//   - `package:flutter/*` imports.
//   - Repositories, services, network or storage code.
//   - View state (loading/error flags) or UI strings.
//
// RULES
//   - Data-layer DTOs are mapped into these types; the UI never sees DTOs.
//   - Keep them `final`/immutable and equality-friendly (`freezed`, `==`,
//     `hashCode`), because view models compare them to decide when to notify.
//   - Only put data here that more than one layer genuinely needs; otherwise
//     keep it local to the layer that owns it.
