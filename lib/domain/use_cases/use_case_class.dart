// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with an optional use case.
// ---------------------------------------------------------------------------
//
// WHERE: lib/domain/use_cases/use_case_class.dart
// LAYER: domain (OPTIONAL — add only when the logic is genuinely shared)
//
// WHAT BELONGS HERE
//   - A single, named business operation that combines several repositories or
//     would otherwise bloat a view model. Example: "create a booking from the
//     current itinerary configuration" (compass_app's `BookingCreateUseCase`).
//   - Pure orchestration: validate input, call repositories, map results,
//     return `Future<Result<T>>`.
//
// WHAT DOES NOT BELONG HERE
//   - State, `ChangeNotifier`, UI concerns, navigation.
//   - Direct network/storage access (go through repositories).
//   - One-line pass-through wrappers around a single repository call.
//
// WHEN TO ADD ONE
//   - The Flutter guide recommends adding use cases as needed, not up front:
//     start with view models calling repositories, and extract a use case once
//     two view models need the same non-trivial workflow.
//
// RULES
//   - Use cases depend on the repository CONTRACTS in `domain/repositories/`
//     (many-to-many). They must never import `data/`, so the domain layer stays
//     independent of how data is fetched.
//   - View models may depend on both use cases and repositories.
//   - Register them in `_sharedProviders` in config/dependencies.dart when they
//     are stateless and used by more than one feature.
