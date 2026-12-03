// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_group_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicGroupListResponseCWProxy {
  MusicGroupListResponse embedded(MusicGroupEmbedded embedded);

  MusicGroupListResponse links(MusicGroupListLinks links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicGroupListResponse call({
    MusicGroupEmbedded embedded,
    MusicGroupListLinks links,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicGroupListResponse.copyWith(...)` or call `instanceOfMusicGroupListResponse.copyWith.fieldName(value)` for a single field.
class _$MusicGroupListResponseCWProxyImpl
    implements _$MusicGroupListResponseCWProxy {
  const _$MusicGroupListResponseCWProxyImpl(this._value);

  final MusicGroupListResponse _value;

  @override
  MusicGroupListResponse embedded(MusicGroupEmbedded embedded) =>
      call(embedded: embedded);

  @override
  MusicGroupListResponse links(MusicGroupListLinks links) => call(links: links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicGroupListResponse call({
    Object? embedded = const $CopyWithPlaceholder(),
    Object? links = const $CopyWithPlaceholder(),
  }) {
    return MusicGroupListResponse(
      embedded: embedded == const $CopyWithPlaceholder() || embedded == null
          ? _value.embedded
          // ignore: cast_nullable_to_non_nullable
          : embedded as MusicGroupEmbedded,
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as MusicGroupListLinks,
    );
  }
}

extension $MusicGroupListResponseCopyWith on MusicGroupListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicGroupListResponse.copyWith(...)` or `instanceOfMusicGroupListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicGroupListResponseCWProxy get copyWith =>
      _$MusicGroupListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicGroupListResponse _$MusicGroupListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicGroupListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_embedded', '_links']);
  final val = MusicGroupListResponse(
    embedded: $checkedConvert(
      '_embedded',
      (v) => MusicGroupEmbedded.fromJson(v as Map<String, dynamic>),
    ),
    links: $checkedConvert(
      '_links',
      (v) => MusicGroupListLinks.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
}, fieldKeyMap: const {'embedded': '_embedded', 'links': '_links'});

Map<String, dynamic> _$MusicGroupListResponseToJson(
  MusicGroupListResponse instance,
) => <String, dynamic>{
  '_embedded': instance.embedded.toJson(),
  '_links': instance.links.toJson(),
};
