// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GalleryResponseCWProxy {
  GalleryResponse links(GalleryLinks links);

  GalleryResponse createdAt(DateTime createdAt);

  GalleryResponse id(int id);

  GalleryResponse isPublic(bool isPublic);

  GalleryResponse itemCount(int itemCount);

  GalleryResponse items(List<GalleryItemResponse> items);

  GalleryResponse lastModifiedAt(DateTime lastModifiedAt);

  GalleryResponse name(String name);

  GalleryResponse ownerId(int? ownerId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  GalleryResponse call({
    GalleryLinks links,
    DateTime createdAt,
    int id,
    bool isPublic,
    int itemCount,
    List<GalleryItemResponse> items,
    DateTime lastModifiedAt,
    String name,
    int? ownerId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGalleryResponse.copyWith(...)` or call `instanceOfGalleryResponse.copyWith.fieldName(value)` for a single field.
class _$GalleryResponseCWProxyImpl implements _$GalleryResponseCWProxy {
  const _$GalleryResponseCWProxyImpl(this._value);

  final GalleryResponse _value;

  @override
  GalleryResponse links(GalleryLinks links) => call(links: links);

  @override
  GalleryResponse createdAt(DateTime createdAt) => call(createdAt: createdAt);

  @override
  GalleryResponse id(int id) => call(id: id);

  @override
  GalleryResponse isPublic(bool isPublic) => call(isPublic: isPublic);

  @override
  GalleryResponse itemCount(int itemCount) => call(itemCount: itemCount);

  @override
  GalleryResponse items(List<GalleryItemResponse> items) => call(items: items);

  @override
  GalleryResponse lastModifiedAt(DateTime lastModifiedAt) =>
      call(lastModifiedAt: lastModifiedAt);

  @override
  GalleryResponse name(String name) => call(name: name);

  @override
  GalleryResponse ownerId(int? ownerId) => call(ownerId: ownerId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GalleryResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? isPublic = const $CopyWithPlaceholder(),
    Object? itemCount = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
    Object? lastModifiedAt = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? ownerId = const $CopyWithPlaceholder(),
  }) {
    return GalleryResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as GalleryLinks,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      isPublic: isPublic == const $CopyWithPlaceholder() || isPublic == null
          ? _value.isPublic
          // ignore: cast_nullable_to_non_nullable
          : isPublic as bool,
      itemCount: itemCount == const $CopyWithPlaceholder() || itemCount == null
          ? _value.itemCount
          // ignore: cast_nullable_to_non_nullable
          : itemCount as int,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<GalleryItemResponse>,
      lastModifiedAt:
          lastModifiedAt == const $CopyWithPlaceholder() ||
              lastModifiedAt == null
          ? _value.lastModifiedAt
          // ignore: cast_nullable_to_non_nullable
          : lastModifiedAt as DateTime,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      ownerId: ownerId == const $CopyWithPlaceholder()
          ? _value.ownerId
          // ignore: cast_nullable_to_non_nullable
          : ownerId as int?,
    );
  }
}

extension $GalleryResponseCopyWith on GalleryResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGalleryResponse.copyWith(...)` or `instanceOfGalleryResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GalleryResponseCWProxy get copyWith => _$GalleryResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryResponse _$GalleryResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'GalleryResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'created_at',
            'id',
            'is_public',
            'item_count',
            'items',
            'last_modified_at',
            'name',
          ],
        );
        final val = GalleryResponse(
          links: $checkedConvert(
            '_links',
            (v) => GalleryLinks.fromJson(v as Map<String, dynamic>),
          ),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          isPublic: $checkedConvert('is_public', (v) => v as bool),
          itemCount: $checkedConvert('item_count', (v) => (v as num).toInt()),
          items: $checkedConvert(
            'items',
            (v) => (v as List<dynamic>)
                .map(
                  (e) =>
                      GalleryItemResponse.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
          ),
          lastModifiedAt: $checkedConvert(
            'last_modified_at',
            (v) => DateTime.parse(v as String),
          ),
          name: $checkedConvert('name', (v) => v as String),
          ownerId: $checkedConvert('owner_id', (v) => (v as num?)?.toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'createdAt': 'created_at',
        'isPublic': 'is_public',
        'itemCount': 'item_count',
        'lastModifiedAt': 'last_modified_at',
        'ownerId': 'owner_id',
      },
    );

Map<String, dynamic> _$GalleryResponseToJson(GalleryResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'created_at': instance.createdAt.toIso8601String(),
      'id': instance.id,
      'is_public': instance.isPublic,
      'item_count': instance.itemCount,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'last_modified_at': instance.lastModifiedAt.toIso8601String(),
      'name': instance.name,
      'owner_id': ?instance.ownerId,
    };
