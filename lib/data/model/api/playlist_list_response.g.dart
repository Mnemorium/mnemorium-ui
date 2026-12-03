// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistListResponseCWProxy {
  PlaylistListResponse links(PlaylistListLinks links);

  PlaylistListResponse items(List<PlaylistResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PlaylistListResponse call({
    PlaylistListLinks links,
    List<PlaylistResponse> items,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPlaylistListResponse.copyWith(...)` or call `instanceOfPlaylistListResponse.copyWith.fieldName(value)` for a single field.
class _$PlaylistListResponseCWProxyImpl
    implements _$PlaylistListResponseCWProxy {
  const _$PlaylistListResponseCWProxyImpl(this._value);

  final PlaylistListResponse _value;

  @override
  PlaylistListResponse links(PlaylistListLinks links) => call(links: links);

  @override
  PlaylistListResponse items(List<PlaylistResponse> items) =>
      call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PlaylistListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return PlaylistListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as PlaylistListLinks,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<PlaylistResponse>,
    );
  }
}

extension $PlaylistListResponseCopyWith on PlaylistListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPlaylistListResponse.copyWith(...)` or `instanceOfPlaylistListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistListResponseCWProxy get copyWith =>
      _$PlaylistListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistListResponse _$PlaylistListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PlaylistListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'items']);
  final val = PlaylistListResponse(
    links: $checkedConvert(
      '_links',
      (v) => PlaylistListLinks.fromJson(v as Map<String, dynamic>),
    ),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => PlaylistResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$PlaylistListResponseToJson(
  PlaylistListResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
};
