// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AlbumSummaryCWProxy {
  AlbumSummary links(AlbumLinks links);

  AlbumSummary coverImageId(int? coverImageId);

  AlbumSummary id(int id);

  AlbumSummary name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AlbumSummary call({AlbumLinks links, int? coverImageId, int id, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAlbumSummary.copyWith(...)` or call `instanceOfAlbumSummary.copyWith.fieldName(value)` for a single field.
class _$AlbumSummaryCWProxyImpl implements _$AlbumSummaryCWProxy {
  const _$AlbumSummaryCWProxyImpl(this._value);

  final AlbumSummary _value;

  @override
  AlbumSummary links(AlbumLinks links) => call(links: links);

  @override
  AlbumSummary coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  AlbumSummary id(int id) => call(id: id);

  @override
  AlbumSummary name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AlbumSummary call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return AlbumSummary(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as AlbumLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $AlbumSummaryCopyWith on AlbumSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAlbumSummary.copyWith(...)` or `instanceOfAlbumSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AlbumSummaryCWProxy get copyWith => _$AlbumSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumSummary _$AlbumSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AlbumSummary',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['_links', 'id', 'name']);
        final val = AlbumSummary(
          links: $checkedConvert(
            '_links',
            (v) => AlbumLinks.fromJson(v as Map<String, dynamic>),
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'links': '_links', 'coverImageId': 'cover_image_id'},
    );

Map<String, dynamic> _$AlbumSummaryToJson(AlbumSummary instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'cover_image_id': ?instance.coverImageId,
      'id': instance.id,
      'name': instance.name,
    };
