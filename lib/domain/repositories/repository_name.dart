// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with a repository contract.
// ---------------------------------------------------------------------------
//
// WHERE: lib/domain/repositories/repository_name.dart
// LAYER: domain
//
// WHAT BELONGS HERE
//   - The abstract interface describing WHICH data the rest of the app may ask
//     for, expressed in domain terms:
//
//       abstract interface class DestinationRepository {
//         Future<Result<List<Destination>>> getDestinations();
//         Future<Result<Destination>> getDestination(String ref);
//       }
//
//   - Only domain types in the signatures (`domain/models/`) and `Result<T>`
//     from `utils/result.dart`. Never DTOs, JSON, HTTP or storage types.
//
// WHAT DOES NOT BELONG HERE
//   - Implementations, `HttpClient` / `SharedPreferences` calls, caching code,
//     try/catch of transport errors.
//   - Flutter/widget imports or `BuildContext`.
//   - Mapping between API models and domain models (a data concern).
//   - Feature UI state, loading flags, navigation.
//
// WHY IT LIVES IN DOMAIN
//   - Use cases in `domain/use_cases/` depend on this contract, not on
//     `data/repositories/`, so the dependency direction stays inward:
//
//       ui  ->  domain  <-  data
//
//   - A use case can be written and tested without the data layer existing.
//
// RULES
//   - One contract per repository. A concrete implementation lives in
//     `data/repositories/` and names its data source: `<name>_api.dart` for the
//     HTTP API, `<name>_local.dart` for local storage, and so on. Never use a
//     generic implementation suffix.
//   - Every method returns `Future<Result<T>>` so callers handle success and
//     failure uniformly.
//   - The implementation is bound behind this abstract type in
//     `config/dependencies.dart`; consumers read the contract only.
//   - Keep the contract small and intention-revealing; split a repository
//     rather than letting it grow into a dumping ground for unrelated calls.
