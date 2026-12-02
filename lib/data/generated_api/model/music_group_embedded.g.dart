// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_group_embedded.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicGroupEmbeddedCWProxy {
  MusicGroupEmbedded items(List<MusicGroupResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicGroupEmbedded call({List<MusicGroupResponse> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicGroupEmbedded.copyWith(...)` or call `instanceOfMusicGroupEmbedded.copyWith.fieldName(value)` for a single field.
class _$MusicGroupEmbeddedCWProxyImpl implements _$MusicGroupEmbeddedCWProxy {
  const _$MusicGroupEmbeddedCWProxyImpl(this._value);

  final MusicGroupEmbedded _value;

  @override
  MusicGroupEmbedded items(List<MusicGroupResponse> items) =>
      call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicGroupEmbedded call({Object? items = const $CopyWithPlaceholder()}) {
    return MusicGroupEmbedded(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<MusicGroupResponse>,
    );
  }
}

extension $MusicGroupEmbeddedCopyWith on MusicGroupEmbedded {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicGroupEmbedded.copyWith(...)` or `instanceOfMusicGroupEmbedded.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicGroupEmbeddedCWProxy get copyWith =>
      _$MusicGroupEmbeddedCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicGroupEmbedded _$MusicGroupEmbeddedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MusicGroupEmbedded', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MusicGroupEmbedded(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MusicGroupResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MusicGroupEmbeddedToJson(MusicGroupEmbedded instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
