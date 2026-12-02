// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_metadata_response_one_of2.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoMetadataResponseOneOf2CWProxy {
  VideoMetadataResponseOneOf2 countryOfOrigin(String? countryOfOrigin);

  VideoMetadataResponseOneOf2 firstAirDate(DateTime? firstAirDate);

  VideoMetadataResponseOneOf2 genres(List<String> genres);

  VideoMetadataResponseOneOf2 kind(VideoMetadataResponseOneOf2KindEnum kind);

  VideoMetadataResponseOneOf2 plot(String plot);

  VideoMetadataResponseOneOf2 title(String title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponseOneOf2(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponseOneOf2(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoMetadataResponseOneOf2 call({
    String? countryOfOrigin,
    DateTime? firstAirDate,
    List<String> genres,
    VideoMetadataResponseOneOf2KindEnum kind,
    String plot,
    String title,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoMetadataResponseOneOf2.copyWith(...)` or call `instanceOfVideoMetadataResponseOneOf2.copyWith.fieldName(value)` for a single field.
class _$VideoMetadataResponseOneOf2CWProxyImpl
    implements _$VideoMetadataResponseOneOf2CWProxy {
  const _$VideoMetadataResponseOneOf2CWProxyImpl(this._value);

  final VideoMetadataResponseOneOf2 _value;

  @override
  VideoMetadataResponseOneOf2 countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  VideoMetadataResponseOneOf2 firstAirDate(DateTime? firstAirDate) =>
      call(firstAirDate: firstAirDate);

  @override
  VideoMetadataResponseOneOf2 genres(List<String> genres) =>
      call(genres: genres);

  @override
  VideoMetadataResponseOneOf2 kind(VideoMetadataResponseOneOf2KindEnum kind) =>
      call(kind: kind);

  @override
  VideoMetadataResponseOneOf2 plot(String plot) => call(plot: plot);

  @override
  VideoMetadataResponseOneOf2 title(String title) => call(title: title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponseOneOf2(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponseOneOf2(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoMetadataResponseOneOf2 call({
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? firstAirDate = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
  }) {
    return VideoMetadataResponseOneOf2(
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      firstAirDate: firstAirDate == const $CopyWithPlaceholder()
          ? _value.firstAirDate
          // ignore: cast_nullable_to_non_nullable
          : firstAirDate as DateTime?,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as VideoMetadataResponseOneOf2KindEnum,
      plot: plot == const $CopyWithPlaceholder() || plot == null
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
    );
  }
}

extension $VideoMetadataResponseOneOf2CopyWith on VideoMetadataResponseOneOf2 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoMetadataResponseOneOf2.copyWith(...)` or `instanceOfVideoMetadataResponseOneOf2.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoMetadataResponseOneOf2CWProxy get copyWith =>
      _$VideoMetadataResponseOneOf2CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoMetadataResponseOneOf2 _$VideoMetadataResponseOneOf2FromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VideoMetadataResponseOneOf2',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['genres', 'kind', 'plot', 'title']);
    final val = VideoMetadataResponseOneOf2(
      countryOfOrigin: $checkedConvert(
        'country_of_origin',
        (v) => v as String?,
      ),
      firstAirDate: $checkedConvert(
        'first_air_date',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      genres: $checkedConvert(
        'genres',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      kind: $checkedConvert(
        'kind',
        (v) => $enumDecode(
          _$VideoMetadataResponseOneOf2KindEnumEnumMap,
          v,
          unknownValue:
              VideoMetadataResponseOneOf2KindEnum.unknownDefaultOpenApi,
        ),
      ),
      plot: $checkedConvert('plot', (v) => v as String),
      title: $checkedConvert('title', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'countryOfOrigin': 'country_of_origin',
    'firstAirDate': 'first_air_date',
  },
);

Map<String, dynamic> _$VideoMetadataResponseOneOf2ToJson(
  VideoMetadataResponseOneOf2 instance,
) => <String, dynamic>{
  'country_of_origin': ?instance.countryOfOrigin,
  'first_air_date': ?instance.firstAirDate?.toIso8601String(),
  'genres': instance.genres,
  'kind': _$VideoMetadataResponseOneOf2KindEnumEnumMap[instance.kind]!,
  'plot': instance.plot,
  'title': instance.title,
};

const _$VideoMetadataResponseOneOf2KindEnumEnumMap = {
  VideoMetadataResponseOneOf2KindEnum.series: 'series',
  VideoMetadataResponseOneOf2KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
