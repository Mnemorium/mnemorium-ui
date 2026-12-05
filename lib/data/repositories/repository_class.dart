// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with a repository
// implementation (or a local/remote pair).
// ---------------------------------------------------------------------------
//
// WHERE: lib/data/repositories/repository_class.dart
// LAYER: data
//
// WHAT BELONGS HERE
//   - Implementations of the contracts declared in `domain/repositories/`.
//     The abstract interface does NOT live here — it lives in domain so that
//     use cases never depend on the data layer:
//
//       class DestinationRepositoryApi implements DestinationRepository {
//         DestinationRepositoryApi({required ApiClient apiClient})
//             : _apiClient = apiClient;
//
//         @override
//         Future<Result<List<Destination>>> getDestinations() async { ... }
//       }
//
//   - One implementation per data source, named for that source:
//       * `repository_class_api.dart`   -> adapts the named HTTP API
//       * `repository_class_local.dart` -> reads fixtures or a local DB
//   - Mapping from `data/model/` DTOs into `domain/models/` entities.
//   - Caching policy (in-memory, disk, invalidation).
//   - Converting exceptions into `Result.error(...)` instead of throwing.
//
// WHAT DOES NOT BELONG HERE
//   - New contracts or interfaces — add those to `domain/repositories/`.
//   - Flutter/widget/`BuildContext` imports.
//   - UI state, loading flags, navigation, localization strings.
//   - Direct `HttpClient` / `SharedPreferences` calls — wrap those in a
//     service and depend on the service.
//
// RULES
//   - Name the implementation for its data source (`Api`, `Local`, `Cache`,
//     and so on), never with a generic implementation suffix. The HTTP API
//     adapter is `<contract>_api.dart` and `<Contract>Api`.
//   - `implements` the domain contract; never redeclare its methods in a
//     parallel interface.
//   - Return `Future<Result<T>>` so every caller handles success and failure
//     the same way.
//   - Depend on abstractions (services) injected through the constructor; never
//     construct dependencies inside the repository.
//   - Repositories are shared across features, which is why `lib/data/` is
//     organised by type and not by feature.
//   - Every implementation is registered behind its contract in
//     `config/dependencies.dart`.
