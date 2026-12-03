// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_gallery_item_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostGalleryItemRequestCWProxy {
  PostGalleryItemRequest mediaId(int mediaId);

  PostGalleryItemRequest type(GalleryItemType type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostGalleryItemRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostGalleryItemRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostGalleryItemRequest call({int mediaId, GalleryItemType type});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostGalleryItemRequest.copyWith(...)` or call `instanceOfPostGalleryItemRequest.copyWith.fieldName(value)` for a single field.
class _$PostGalleryItemRequestCWProxyImpl
    implements _$PostGalleryItemRequestCWProxy {
  const _$PostGalleryItemRequestCWProxyImpl(this._value);

  final PostGalleryItemRequest _value;

  @override
  PostGalleryItemRequest mediaId(int mediaId) => call(mediaId: mediaId);

  @override
  PostGalleryItemRequest type(GalleryItemType type) => call(type: type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostGalleryItemRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostGalleryItemRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostGalleryItemRequest call({
    Object? mediaId = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
  }) {
    return PostGalleryItemRequest(
      mediaId: mediaId == const $CopyWithPlaceholder() || mediaId == null
          ? _value.mediaId
          // ignore: cast_nullable_to_non_nullable
          : mediaId as int,
      type: type == const $CopyWithPlaceholder() || type == null
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as GalleryItemType,
    );
  }
}

extension $PostGalleryItemRequestCopyWith on PostGalleryItemRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostGalleryItemRequest.copyWith(...)` or `instanceOfPostGalleryItemRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostGalleryItemRequestCWProxy get copyWith =>
      _$PostGalleryItemRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostGalleryItemRequest _$PostGalleryItemRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PostGalleryItemRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['media_id', 'type']);
  final val = PostGalleryItemRequest(
    mediaId: $checkedConvert('media_id', (v) => (v as num).toInt()),
    type: $checkedConvert(
      'type',
      (v) => $enumDecode(
        _$GalleryItemTypeEnumMap,
        v,
        unknownValue: GalleryItemType.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
}, fieldKeyMap: const {'mediaId': 'media_id'});

Map<String, dynamic> _$PostGalleryItemRequestToJson(
  PostGalleryItemRequest instance,
) => <String, dynamic>{
  'media_id': instance.mediaId,
  'type': _$GalleryItemTypeEnumMap[instance.type]!,
};

const _$GalleryItemTypeEnumMap = {
  GalleryItemType.image: 'image',
  GalleryItemType.video: 'video',
  GalleryItemType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
