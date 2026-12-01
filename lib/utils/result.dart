// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the Result type.
// ---------------------------------------------------------------------------
//
// WHERE: lib/utils/result.dart
// LAYER: cross-cutting utility
//
// WHAT BELONGS HERE
//   - The app-wide success/failure contract, implemented as a sealed type:
//
//       sealed class Result<T> {
//         const factory Result.ok(T value) = Ok._;
//         const factory Result.error(Exception error) = Error._;
//       }
//
//   - `Ok<T>` (holds `value`) and `Error<T>` (holds `error`).
//   - Consumed with exhaustive pattern matching:
//
//       switch (result) {
//         case Ok<List<Item>>(): use(result.value);
//         case Error<List<Item>>(): log(result.error);
//       }
//
// WHAT DOES NOT BELONG HERE
//   - Flutter widget imports or UI concerns.
//   - Logging, retries, or error-message localisation.
//   - Feature-specific error subclasses.
//
// RULES
//   - Repositories, services and use cases return `Future<Result<T>>`; do not
//     let raw exceptions escape the data layer.
//   - View models translate `Error` into user-facing state; widgets translate
//     that state into UI.
//   - Keep it dependency-free so every layer can import it.
