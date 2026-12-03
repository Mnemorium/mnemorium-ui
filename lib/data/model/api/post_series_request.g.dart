// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_series_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostSeriesRequestCWProxy {
  PostSeriesRequest countryOfOrigin(String? countryOfOrigin);

  PostSeriesRequest coverImageId(int? coverImageId);

  PostSeriesRequest firstAirDate(DateTime? firstAirDate);

  PostSeriesRequest genres(List<String>? genres);

  PostSeriesRequest name(String name);

  PostSeriesRequest plot(String? plot);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostSeriesRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostSeriesRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostSeriesRequest call({
    String? countryOfOrigin,
    int? coverImageId,
    DateTime? firstAirDate,
    List<String>? genres,
    String name,
    String? plot,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostSeriesRequest.copyWith(...)` or call `instanceOfPostSeriesRequest.copyWith.fieldName(value)` for a single field.
class _$PostSeriesRequestCWProxyImpl implements _$PostSeriesRequestCWProxy {
  const _$PostSeriesRequestCWProxyImpl(this._value);

  final PostSeriesRequest _value;

  @override
  PostSeriesRequest countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  PostSeriesRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PostSeriesRequest firstAirDate(DateTime? firstAirDate) =>
      call(firstAirDate: firstAirDate);

  @override
  PostSeriesRequest genres(List<String>? genres) => call(genres: genres);

  @override
  PostSeriesRequest name(String name) => call(name: name);

  @override
  PostSeriesRequest plot(String? plot) => call(plot: plot);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostSeriesRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostSeriesRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostSeriesRequest call({
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? firstAirDate = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
  }) {
    return PostSeriesRequest(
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
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      plot: plot == const $CopyWithPlaceholder()
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String?,
    );
  }
}

extension $PostSeriesRequestCopyWith on PostSeriesRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostSeriesRequest.copyWith(...)` or `instanceOfPostSeriesRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostSeriesRequestCWProxy get copyWith =>
      _$PostSeriesRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostSeriesRequest _$PostSeriesRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PostSeriesRequest',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['name']);
        final val = PostSeriesRequest(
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
          name: $checkedConvert('name', (v) => v as String),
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

Map<String, dynamic> _$PostSeriesRequestToJson(PostSeriesRequest instance) =>
    <String, dynamic>{
      'country_of_origin': ?instance.countryOfOrigin,
      'cover_image_id': ?instance.coverImageId,
      'first_air_date': ?instance.firstAirDate?.toIso8601String(),
      'genres': ?instance.genres,
      'name': instance.name,
      'plot': ?instance.plot,
    };
