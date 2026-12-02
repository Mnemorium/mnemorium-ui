// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reorder_playlist_tracks_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ReorderPlaylistTracksRequestCWProxy {
  ReorderPlaylistTracksRequest order(List<int> order);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ReorderPlaylistTracksRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ReorderPlaylistTracksRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  ReorderPlaylistTracksRequest call({List<int> order});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfReorderPlaylistTracksRequest.copyWith(...)` or call `instanceOfReorderPlaylistTracksRequest.copyWith.fieldName(value)` for a single field.
class _$ReorderPlaylistTracksRequestCWProxyImpl
    implements _$ReorderPlaylistTracksRequestCWProxy {
  const _$ReorderPlaylistTracksRequestCWProxyImpl(this._value);

  final ReorderPlaylistTracksRequest _value;

  @override
  ReorderPlaylistTracksRequest order(List<int> order) => call(order: order);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ReorderPlaylistTracksRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ReorderPlaylistTracksRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ReorderPlaylistTracksRequest call({
    Object? order = const $CopyWithPlaceholder(),
  }) {
    return ReorderPlaylistTracksRequest(
      order: order == const $CopyWithPlaceholder() || order == null
          ? _value.order
          // ignore: cast_nullable_to_non_nullable
          : order as List<int>,
    );
  }
}

extension $ReorderPlaylistTracksRequestCopyWith
    on ReorderPlaylistTracksRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfReorderPlaylistTracksRequest.copyWith(...)` or `instanceOfReorderPlaylistTracksRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ReorderPlaylistTracksRequestCWProxy get copyWith =>
      _$ReorderPlaylistTracksRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReorderPlaylistTracksRequest _$ReorderPlaylistTracksRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ReorderPlaylistTracksRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['order']);
  final val = ReorderPlaylistTracksRequest(
    order: $checkedConvert(
      'order',
      (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ReorderPlaylistTracksRequestToJson(
  ReorderPlaylistTracksRequest instance,
) => <String, dynamic>{'order': instance.order};
