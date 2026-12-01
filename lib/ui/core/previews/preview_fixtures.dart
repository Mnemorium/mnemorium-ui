// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Add sample data for previews here.
// ---------------------------------------------------------------------------
//
// WHERE: lib/ui/core/previews/preview_fixtures.dart
// LAYER: UI — preview infrastructure (never imported by app code)
//
// WHAT BELONGS HERE
//   - Canned domain models and builders used only by previews, for example:
//
//       Destination previewDestination({String ref = 'lisbon'}) =>
//           Destination(ref: ref, name: 'Lisbon', ...);
//
//   - Deterministic sample lists for populated/empty/long-content states.
//   - Fake repository instances when a preview needs real behaviour rather
//     than a static model.
//
// WHAT DOES NOT BELONG HERE
//   - Widgets or preview annotations — keep those with the widget.
//   - Production data access, HTTP or asset loading.
//   - Real repository implementations.
//
// WHY NOT `testing/models/` OR `testing/fakes/`
//   - The Widget Previewer only indexes sources under the package's `lib/`, so
//     previews cannot import from the top-level `testing/` folder.
//   - Keep test-only builders in `testing/`; duplicate the small fixtures a
//     preview needs here. If the two drift, the preview is still type-checked
//     against the real domain models.
//
// RULES
//   - One builder per model, with named parameters and sensible defaults.
//   - No randomness or clock reads: a preview must render identically on every
//     hot reload.
//   - Grow this file only when a second preview needs the same fixture.
