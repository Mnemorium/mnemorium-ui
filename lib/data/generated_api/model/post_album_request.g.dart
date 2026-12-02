// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_album_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostAlbumRequestCWProxy {
  PostAlbumRequest coverImageId(int? coverImageId);

  PostAlbumRequest genres(List<String>? genres);

  PostAlbumRequest musicGroupId(int musicGroupId);

  PostAlbumRequest name(String name);

  PostAlbumRequest productionType(ProductionTypeRequest? productionType);

  PostAlbumRequest releaseDate(DateTime? releaseDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostAlbumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostAlbumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostAlbumRequest call({
    int? coverImageId,
    List<String>? genres,
    int musicGroupId,
    String name,
    ProductionTypeRequest? productionType,
    DateTime? releaseDate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostAlbumRequest.copyWith(...)` or call `instanceOfPostAlbumRequest.copyWith.fieldName(value)` for a single field.
class _$PostAlbumRequestCWProxyImpl implements _$PostAlbumRequestCWProxy {
  const _$PostAlbumRequestCWProxyImpl(this._value);

  final PostAlbumRequest _value;

  @override
  PostAlbumRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PostAlbumRequest genres(List<String>? genres) => call(genres: genres);

  @override
  PostAlbumRequest musicGroupId(int musicGroupId) =>
      call(musicGroupId: musicGroupId);

  @override
  PostAlbumRequest name(String name) => call(name: name);

  @override
  PostAlbumRequest productionType(ProductionTypeRequest? productionType) =>
      call(productionType: productionType);

  @override
  PostAlbumRequest releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostAlbumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostAlbumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostAlbumRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? musicGroupId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? productionType = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
  }) {
    return PostAlbumRequest(
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      genres: genres == const $CopyWithPlaceholder()
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>?,
      musicGroupId:
          musicGroupId == const $CopyWithPlaceholder() || musicGroupId == null
          ? _value.musicGroupId
          // ignore: cast_nullable_to_non_nullable
          : musicGroupId as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      productionType: productionType == const $CopyWithPlaceholder()
          ? _value.productionType
          // ignore: cast_nullable_to_non_nullable
          : productionType as ProductionTypeRequest?,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
    );
  }
}

extension $PostAlbumRequestCopyWith on PostAlbumRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostAlbumRequest.copyWith(...)` or `instanceOfPostAlbumRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostAlbumRequestCWProxy get copyWith => _$PostAlbumRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAlbumRequest _$PostAlbumRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PostAlbumRequest',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['music_group_id', 'name']);
        final val = PostAlbumRequest(
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          genres: $checkedConvert(
            'genres',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          musicGroupId: $checkedConvert(
            'music_group_id',
            (v) => (v as num).toInt(),
          ),
          name: $checkedConvert('name', (v) => v as String),
          productionType: $checkedConvert(
            'production_type',
            (v) => $enumDecodeNullable(
              _$ProductionTypeRequestEnumMap,
              v,
              unknownValue: ProductionTypeRequest.unknownDefaultOpenApi,
            ),
          ),
          releaseDate: $checkedConvert(
            'release_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'coverImageId': 'cover_image_id',
        'musicGroupId': 'music_group_id',
        'productionType': 'production_type',
        'releaseDate': 'release_date',
      },
    );

Map<String, dynamic> _$PostAlbumRequestToJson(
  PostAlbumRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'genres': ?instance.genres,
  'music_group_id': instance.musicGroupId,
  'name': instance.name,
  'production_type': ?_$ProductionTypeRequestEnumMap[instance.productionType],
  'release_date': ?instance.releaseDate?.toIso8601String(),
};

const _$ProductionTypeRequestEnumMap = {
  ProductionTypeRequest.COMPILATION: 'COMPILATION',
  ProductionTypeRequest.DEMO: 'DEMO',
  ProductionTypeRequest.DJMIX: 'DJMIX',
  ProductionTypeRequest.LIVE: 'LIVE',
  ProductionTypeRequest.MIXTAPE: 'MIXTAPE',
  ProductionTypeRequest.REMIX: 'REMIX',
  ProductionTypeRequest.SOUNDTRACK: 'SOUNDTRACK',
  ProductionTypeRequest.STUDIO: 'STUDIO',
  ProductionTypeRequest.unknownDefaultOpenApi: 'unknown_default_open_api',
};
