// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_album_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchAlbumRequestCWProxy {
  PatchAlbumRequest coverImageId(int? coverImageId);

  PatchAlbumRequest genres(List<String>? genres);

  PatchAlbumRequest musicGroupId(int? musicGroupId);

  PatchAlbumRequest name(String? name);

  PatchAlbumRequest productionType(ProductionTypeRequest? productionType);

  PatchAlbumRequest releaseDate(DateTime? releaseDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchAlbumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchAlbumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchAlbumRequest call({
    int? coverImageId,
    List<String>? genres,
    int? musicGroupId,
    String? name,
    ProductionTypeRequest? productionType,
    DateTime? releaseDate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchAlbumRequest.copyWith(...)` or call `instanceOfPatchAlbumRequest.copyWith.fieldName(value)` for a single field.
class _$PatchAlbumRequestCWProxyImpl implements _$PatchAlbumRequestCWProxy {
  const _$PatchAlbumRequestCWProxyImpl(this._value);

  final PatchAlbumRequest _value;

  @override
  PatchAlbumRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PatchAlbumRequest genres(List<String>? genres) => call(genres: genres);

  @override
  PatchAlbumRequest musicGroupId(int? musicGroupId) =>
      call(musicGroupId: musicGroupId);

  @override
  PatchAlbumRequest name(String? name) => call(name: name);

  @override
  PatchAlbumRequest productionType(ProductionTypeRequest? productionType) =>
      call(productionType: productionType);

  @override
  PatchAlbumRequest releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchAlbumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchAlbumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchAlbumRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? musicGroupId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? productionType = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
  }) {
    return PatchAlbumRequest(
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      genres: genres == const $CopyWithPlaceholder()
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>?,
      musicGroupId: musicGroupId == const $CopyWithPlaceholder()
          ? _value.musicGroupId
          // ignore: cast_nullable_to_non_nullable
          : musicGroupId as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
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

extension $PatchAlbumRequestCopyWith on PatchAlbumRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchAlbumRequest.copyWith(...)` or `instanceOfPatchAlbumRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchAlbumRequestCWProxy get copyWith =>
      _$PatchAlbumRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchAlbumRequest _$PatchAlbumRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PatchAlbumRequest',
      json,
      ($checkedConvert) {
        final val = PatchAlbumRequest(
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
            (v) => (v as num?)?.toInt(),
          ),
          name: $checkedConvert('name', (v) => v as String?),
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

Map<String, dynamic> _$PatchAlbumRequestToJson(
  PatchAlbumRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'genres': ?instance.genres,
  'music_group_id': ?instance.musicGroupId,
  'name': ?instance.name,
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
