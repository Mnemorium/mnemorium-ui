// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_embedded.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AlbumEmbeddedCWProxy {
  AlbumEmbedded items(List<AlbumSummary> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  AlbumEmbedded call({List<AlbumSummary> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAlbumEmbedded.copyWith(...)` or call `instanceOfAlbumEmbedded.copyWith.fieldName(value)` for a single field.
class _$AlbumEmbeddedCWProxyImpl implements _$AlbumEmbeddedCWProxy {
  const _$AlbumEmbeddedCWProxyImpl(this._value);

  final AlbumEmbedded _value;

  @override
  AlbumEmbedded items(List<AlbumSummary> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AlbumEmbedded call({Object? items = const $CopyWithPlaceholder()}) {
    return AlbumEmbedded(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AlbumSummary>,
    );
  }
}

extension $AlbumEmbeddedCopyWith on AlbumEmbedded {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAlbumEmbedded.copyWith(...)` or `instanceOfAlbumEmbedded.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AlbumEmbeddedCWProxy get copyWith => _$AlbumEmbeddedCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumEmbedded _$AlbumEmbeddedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AlbumEmbedded', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = AlbumEmbedded(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AlbumSummary.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AlbumEmbeddedToJson(AlbumEmbedded instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
