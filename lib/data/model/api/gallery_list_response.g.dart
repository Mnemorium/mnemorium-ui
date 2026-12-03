// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GalleryListResponseCWProxy {
  GalleryListResponse links(GalleryListLinks links);

  GalleryListResponse items(List<GalleryResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  GalleryListResponse call({
    GalleryListLinks links,
    List<GalleryResponse> items,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGalleryListResponse.copyWith(...)` or call `instanceOfGalleryListResponse.copyWith.fieldName(value)` for a single field.
class _$GalleryListResponseCWProxyImpl implements _$GalleryListResponseCWProxy {
  const _$GalleryListResponseCWProxyImpl(this._value);

  final GalleryListResponse _value;

  @override
  GalleryListResponse links(GalleryListLinks links) => call(links: links);

  @override
  GalleryListResponse items(List<GalleryResponse> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GalleryListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return GalleryListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as GalleryListLinks,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<GalleryResponse>,
    );
  }
}

extension $GalleryListResponseCopyWith on GalleryListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGalleryListResponse.copyWith(...)` or `instanceOfGalleryListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GalleryListResponseCWProxy get copyWith =>
      _$GalleryListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryListResponse _$GalleryListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GalleryListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'items']);
      final val = GalleryListResponse(
        links: $checkedConvert(
          '_links',
          (v) => GalleryListLinks.fromJson(v as Map<String, dynamic>),
        ),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => GalleryResponse.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$GalleryListResponseToJson(
  GalleryListResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
};
