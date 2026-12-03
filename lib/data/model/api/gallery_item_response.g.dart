// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_item_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GalleryItemResponseCWProxy {
  GalleryItemResponse links(SelfLinks links);

  GalleryItemResponse addedAt(DateTime addedAt);

  GalleryItemResponse fileId(int fileId);

  GalleryItemResponse id(int id);

  GalleryItemResponse mediaId(int mediaId);

  GalleryItemResponse name(String name);

  GalleryItemResponse type(GalleryItemType type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryItemResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryItemResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  GalleryItemResponse call({
    SelfLinks links,
    DateTime addedAt,
    int fileId,
    int id,
    int mediaId,
    String name,
    GalleryItemType type,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGalleryItemResponse.copyWith(...)` or call `instanceOfGalleryItemResponse.copyWith.fieldName(value)` for a single field.
class _$GalleryItemResponseCWProxyImpl implements _$GalleryItemResponseCWProxy {
  const _$GalleryItemResponseCWProxyImpl(this._value);

  final GalleryItemResponse _value;

  @override
  GalleryItemResponse links(SelfLinks links) => call(links: links);

  @override
  GalleryItemResponse addedAt(DateTime addedAt) => call(addedAt: addedAt);

  @override
  GalleryItemResponse fileId(int fileId) => call(fileId: fileId);

  @override
  GalleryItemResponse id(int id) => call(id: id);

  @override
  GalleryItemResponse mediaId(int mediaId) => call(mediaId: mediaId);

  @override
  GalleryItemResponse name(String name) => call(name: name);

  @override
  GalleryItemResponse type(GalleryItemType type) => call(type: type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryItemResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryItemResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GalleryItemResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? addedAt = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? mediaId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
  }) {
    return GalleryItemResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      addedAt: addedAt == const $CopyWithPlaceholder() || addedAt == null
          ? _value.addedAt
          // ignore: cast_nullable_to_non_nullable
          : addedAt as DateTime,
      fileId: fileId == const $CopyWithPlaceholder() || fileId == null
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      mediaId: mediaId == const $CopyWithPlaceholder() || mediaId == null
          ? _value.mediaId
          // ignore: cast_nullable_to_non_nullable
          : mediaId as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      type: type == const $CopyWithPlaceholder() || type == null
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as GalleryItemType,
    );
  }
}

extension $GalleryItemResponseCopyWith on GalleryItemResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGalleryItemResponse.copyWith(...)` or `instanceOfGalleryItemResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GalleryItemResponseCWProxy get copyWith =>
      _$GalleryItemResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryItemResponse _$GalleryItemResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'GalleryItemResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'added_at',
            'file_id',
            'id',
            'media_id',
            'name',
            'type',
          ],
        );
        final val = GalleryItemResponse(
          links: $checkedConvert(
            '_links',
            (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
          ),
          addedAt: $checkedConvert(
            'added_at',
            (v) => DateTime.parse(v as String),
          ),
          fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          mediaId: $checkedConvert('media_id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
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
      },
      fieldKeyMap: const {
        'links': '_links',
        'addedAt': 'added_at',
        'fileId': 'file_id',
        'mediaId': 'media_id',
      },
    );

Map<String, dynamic> _$GalleryItemResponseToJson(
  GalleryItemResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'added_at': instance.addedAt.toIso8601String(),
  'file_id': instance.fileId,
  'id': instance.id,
  'media_id': instance.mediaId,
  'name': instance.name,
  'type': _$GalleryItemTypeEnumMap[instance.type]!,
};

const _$GalleryItemTypeEnumMap = {
  GalleryItemType.image: 'image',
  GalleryItemType.video: 'video',
  GalleryItemType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
