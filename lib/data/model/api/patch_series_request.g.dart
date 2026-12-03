// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_series_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchSeriesRequestCWProxy {
  PatchSeriesRequest countryOfOrigin(String? countryOfOrigin);

  PatchSeriesRequest coverImageId(int? coverImageId);

  PatchSeriesRequest firstAirDate(DateTime? firstAirDate);

  PatchSeriesRequest genres(List<String>? genres);

  PatchSeriesRequest name(String? name);

  PatchSeriesRequest plot(String? plot);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchSeriesRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchSeriesRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchSeriesRequest call({
    String? countryOfOrigin,
    int? coverImageId,
    DateTime? firstAirDate,
    List<String>? genres,
    String? name,
    String? plot,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchSeriesRequest.copyWith(...)` or call `instanceOfPatchSeriesRequest.copyWith.fieldName(value)` for a single field.
class _$PatchSeriesRequestCWProxyImpl implements _$PatchSeriesRequestCWProxy {
  const _$PatchSeriesRequestCWProxyImpl(this._value);

  final PatchSeriesRequest _value;

  @override
  PatchSeriesRequest countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  PatchSeriesRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PatchSeriesRequest firstAirDate(DateTime? firstAirDate) =>
      call(firstAirDate: firstAirDate);

  @override
  PatchSeriesRequest genres(List<String>? genres) => call(genres: genres);

  @override
  PatchSeriesRequest name(String? name) => call(name: name);

  @override
  PatchSeriesRequest plot(String? plot) => call(plot: plot);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchSeriesRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchSeriesRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchSeriesRequest call({
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? firstAirDate = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
  }) {
    return PatchSeriesRequest(
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      firstAirDate: firstAirDate == const $CopyWithPlaceholder()
          ? _value.firstAirDate
          // ignore: cast_nullable_to_non_nullable
          : firstAirDate as DateTime?,
      genres: genres == const $CopyWithPlaceholder()
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      plot: plot == const $CopyWithPlaceholder()
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String?,
    );
  }
}

extension $PatchSeriesRequestCopyWith on PatchSeriesRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchSeriesRequest.copyWith(...)` or `instanceOfPatchSeriesRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchSeriesRequestCWProxy get copyWith =>
      _$PatchSeriesRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchSeriesRequest _$PatchSeriesRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PatchSeriesRequest',
      json,
      ($checkedConvert) {
        final val = PatchSeriesRequest(
          countryOfOrigin: $checkedConvert(
            'country_of_origin',
            (v) => v as String?,
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          firstAirDate: $checkedConvert(
            'first_air_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          genres: $checkedConvert(
            'genres',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          name: $checkedConvert('name', (v) => v as String?),
          plot: $checkedConvert('plot', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'countryOfOrigin': 'country_of_origin',
        'coverImageId': 'cover_image_id',
        'firstAirDate': 'first_air_date',
      },
    );

Map<String, dynamic> _$PatchSeriesRequestToJson(PatchSeriesRequest instance) =>
    <String, dynamic>{
      'country_of_origin': ?instance.countryOfOrigin,
      'cover_image_id': ?instance.coverImageId,
      'first_air_date': ?instance.firstAirDate?.toIso8601String(),
      'genres': ?instance.genres,
      'name': ?instance.name,
      'plot': ?instance.plot,
    };
