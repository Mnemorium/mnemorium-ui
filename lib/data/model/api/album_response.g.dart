// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AlbumResponseCWProxy {
  AlbumResponse links(AlbumLinks links);

  AlbumResponse coverImageId(int? coverImageId);

  AlbumResponse genres(List<String> genres);

  AlbumResponse id(int id);

  AlbumResponse mediums(List<MediumResponse> mediums);

  AlbumResponse name(String name);

  AlbumResponse productionType(String? productionType);

  AlbumResponse releaseDate(DateTime? releaseDate);

  AlbumResponse trackCount(int trackCount);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  AlbumResponse call({
    AlbumLinks links,
    int? coverImageId,
    List<String> genres,
    int id,
    List<MediumResponse> mediums,
    String name,
    String? productionType,
    DateTime? releaseDate,
    int trackCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAlbumResponse.copyWith(...)` or call `instanceOfAlbumResponse.copyWith.fieldName(value)` for a single field.
class _$AlbumResponseCWProxyImpl implements _$AlbumResponseCWProxy {
  const _$AlbumResponseCWProxyImpl(this._value);

  final AlbumResponse _value;

  @override
  AlbumResponse links(AlbumLinks links) => call(links: links);

  @override
  AlbumResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  AlbumResponse genres(List<String> genres) => call(genres: genres);

  @override
  AlbumResponse id(int id) => call(id: id);

  @override
  AlbumResponse mediums(List<MediumResponse> mediums) => call(mediums: mediums);

  @override
  AlbumResponse name(String name) => call(name: name);

  @override
  AlbumResponse productionType(String? productionType) =>
      call(productionType: productionType);

  @override
  AlbumResponse releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  @override
  AlbumResponse trackCount(int trackCount) => call(trackCount: trackCount);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AlbumResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? mediums = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? productionType = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
    Object? trackCount = const $CopyWithPlaceholder(),
  }) {
    return AlbumResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as AlbumLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      mediums: mediums == const $CopyWithPlaceholder() || mediums == null
          ? _value.mediums
          // ignore: cast_nullable_to_non_nullable
          : mediums as List<MediumResponse>,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      productionType: productionType == const $CopyWithPlaceholder()
          ? _value.productionType
          // ignore: cast_nullable_to_non_nullable
          : productionType as String?,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
      trackCount:
          trackCount == const $CopyWithPlaceholder() || trackCount == null
          ? _value.trackCount
          // ignore: cast_nullable_to_non_nullable
          : trackCount as int,
    );
  }
}

extension $AlbumResponseCopyWith on AlbumResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAlbumResponse.copyWith(...)` or `instanceOfAlbumResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AlbumResponseCWProxy get copyWith => _$AlbumResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumResponse _$AlbumResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AlbumResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'genres',
            'id',
            'mediums',
            'name',
            'track_count',
          ],
        );
        final val = AlbumResponse(
          links: $checkedConvert(
            '_links',
            (v) => AlbumLinks.fromJson(v as Map<String, dynamic>),
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          genres: $checkedConvert(
            'genres',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          mediums: $checkedConvert(
            'mediums',
            (v) => (v as List<dynamic>)
                .map((e) => MediumResponse.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          name: $checkedConvert('name', (v) => v as String),
          productionType: $checkedConvert(
            'production_type',
            (v) => v as String?,
          ),
          releaseDate: $checkedConvert(
            'release_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          trackCount: $checkedConvert('track_count', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'coverImageId': 'cover_image_id',
        'productionType': 'production_type',
        'releaseDate': 'release_date',
        'trackCount': 'track_count',
      },
    );

Map<String, dynamic> _$AlbumResponseToJson(AlbumResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'cover_image_id': ?instance.coverImageId,
      'genres': instance.genres,
      'id': instance.id,
      'mediums': instance.mediums.map((e) => e.toJson()).toList(),
      'name': instance.name,
      'production_type': ?instance.productionType,
      'release_date': ?instance.releaseDate?.toIso8601String(),
      'track_count': instance.trackCount,
    };
