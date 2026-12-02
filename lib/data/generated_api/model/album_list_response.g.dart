// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AlbumListResponseCWProxy {
  AlbumListResponse embedded(AlbumEmbedded embedded);

  AlbumListResponse links(AlbumListLinks links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  AlbumListResponse call({AlbumEmbedded embedded, AlbumListLinks links});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAlbumListResponse.copyWith(...)` or call `instanceOfAlbumListResponse.copyWith.fieldName(value)` for a single field.
class _$AlbumListResponseCWProxyImpl implements _$AlbumListResponseCWProxy {
  const _$AlbumListResponseCWProxyImpl(this._value);

  final AlbumListResponse _value;

  @override
  AlbumListResponse embedded(AlbumEmbedded embedded) =>
      call(embedded: embedded);

  @override
  AlbumListResponse links(AlbumListLinks links) => call(links: links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AlbumListResponse call({
    Object? embedded = const $CopyWithPlaceholder(),
    Object? links = const $CopyWithPlaceholder(),
  }) {
    return AlbumListResponse(
      embedded: embedded == const $CopyWithPlaceholder() || embedded == null
          ? _value.embedded
          // ignore: cast_nullable_to_non_nullable
          : embedded as AlbumEmbedded,
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as AlbumListLinks,
    );
  }
}

extension $AlbumListResponseCopyWith on AlbumListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAlbumListResponse.copyWith(...)` or `instanceOfAlbumListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AlbumListResponseCWProxy get copyWith =>
      _$AlbumListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumListResponse _$AlbumListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AlbumListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_embedded', '_links']);
      final val = AlbumListResponse(
        embedded: $checkedConvert(
          '_embedded',
          (v) => AlbumEmbedded.fromJson(v as Map<String, dynamic>),
        ),
        links: $checkedConvert(
          '_links',
          (v) => AlbumListLinks.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'embedded': '_embedded', 'links': '_links'});

Map<String, dynamic> _$AlbumListResponseToJson(AlbumListResponse instance) =>
    <String, dynamic>{
      '_embedded': instance.embedded.toJson(),
      '_links': instance.links.toJson(),
    };
