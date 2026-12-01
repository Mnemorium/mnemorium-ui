// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the composition root.
// ---------------------------------------------------------------------------
//
// WHERE: lib/config/dependencies.dart
// LAYER: cross-cutting (wiring only)
//
// WHAT BELONGS HERE
//   - The one place where concrete classes are constructed and registered with
//     `package:provider` (`Provider`, `ChangeNotifierProvider`,
//     `Provider.value`).
//   - One provider list per environment, for example:
//       * `providersLocal`  -> fake/local repositories, always logged in
//       * `providersRemote` -> ApiClient + HTTP-backed repositories
//   - A private `_sharedProviders` list for bindings that are identical in
//     every environment (typically use cases).
//   - Bindings must be declared as the ABSTRACT type, not the implementation.
//     The abstract type is imported from `domain/repositories/` (the contract);
//     the implementation is imported from `data/repositories/`:
//
//       Provider(
//         create: (context) =>
//             DestinationRepositoryRemote(apiClient: context.read())
//                 as DestinationRepository,
//       )
//
//   - Pick the provider type by lifecycle:
//       * `ChangeNotifierProvider` for objects the UI listens to (auth state).
//       * `Provider(create: ...)` for plain services/repositories/use cases.
//       * `Provider.value` only for an instance that must be a singleton
//         (e.g. the in-memory itinerary draft).
//
// WHAT DOES NOT BELONG HERE
//   - Widgets, BuildContext-dependent UI, business logic.
//   - `runApp` calls — those are in the three main_*.dart entry points.
//
// RULES
//   - Nothing outside this file may construct a repository or service.
//   - Consumers only ever call `context.read<AbstractType>()`.
//   - Keep the local and remote lists structurally mirrored: the same feature
//     must work against either set without code changes.
