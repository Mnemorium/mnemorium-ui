// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with a service class.
// ---------------------------------------------------------------------------
//
// WHERE: lib/data/services/service_class.dart
// LAYER: data
//
// WHAT BELONGS HERE
//   - Thin, reusable wrappers around exactly one external system:
//       * `ApiClient`            -> HTTP calls, headers, status codes
//       * `AuthApiClient`        -> login/logout endpoints + token refresh
//       * `SharedPreferencesService` -> key-value persistence
//       * `LocalDataService`     -> loads bundled JSON fixtures from assets
//       * a database / secure storage / platform-channel wrapper
//   - Serialization glue: decode JSON into `data/model/` DTOs.
//   - Configuration that belongs to the transport (host, port, timeouts,
//     auth headers).
//
// WHAT DOES NOT BELONG HERE
//   - Flutter UI imports, navigation, view state.
//   - Feature-specific business rules.
//   - Decisions about which implementation an environment uses.
//
// RULES
//   - A service knows about one system only and is reused by many repositories.
//   - Prefer returning `Result<T>` and swallowing transport exceptions into
//     `Result.error`, so repositories do not repeat try/catch.
//   - Never call a service directly from a view model or widget — go through a
//     repository.
