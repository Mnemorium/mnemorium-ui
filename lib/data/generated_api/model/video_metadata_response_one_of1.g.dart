// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_metadata_response_one_of1.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoMetadataResponseOneOf1CWProxy {
  VideoMetadataResponseOneOf1 countryOfOrigin(String? countryOfOrigin);

  VideoMetadataResponseOneOf1 genres(List<String> genres);

  VideoMetadataResponseOneOf1 kind(VideoMetadataResponseOneOf1KindEnum kind);

  VideoMetadataResponseOneOf1 plot(String plot);

  VideoMetadataResponseOneOf1 releaseDate(DateTime? releaseDate);

  VideoMetadataResponseOneOf1 title(String title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoMetadataResponseOneOf1 call({
    String? countryOfOrigin,
    List<String> genres,
    VideoMetadataResponseOneOf1KindEnum kind,
    String plot,
    DateTime? releaseDate,
    String title,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoMetadataResponseOneOf1.copyWith(...)` or call `instanceOfVideoMetadataResponseOneOf1.copyWith.fieldName(value)` for a single field.
class _$VideoMetadataResponseOneOf1CWProxyImpl
    implements _$VideoMetadataResponseOneOf1CWProxy {
  const _$VideoMetadataResponseOneOf1CWProxyImpl(this._value);

  final VideoMetadataResponseOneOf1 _value;

  @override
  VideoMetadataResponseOneOf1 countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  VideoMetadataResponseOneOf1 genres(List<String> genres) =>
      call(genres: genres);

  @override
  VideoMetadataResponseOneOf1 kind(VideoMetadataResponseOneOf1KindEnum kind) =>
      call(kind: kind);

  @override
  VideoMetadataResponseOneOf1 plot(String plot) => call(plot: plot);

  @override
  VideoMetadataResponseOneOf1 releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  @override
  VideoMetadataResponseOneOf1 title(String title) => call(title: title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoMetadataResponseOneOf1 call({
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
  }) {
    return VideoMetadataResponseOneOf1(
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as VideoMetadataResponseOneOf1KindEnum,
      plot: plot == const $CopyWithPlaceholder() || plot == null
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
    );
  }
}

extension $VideoMetadataResponseOneOf1CopyWith on VideoMetadataResponseOneOf1 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoMetadataResponseOneOf1.copyWith(...)` or `instanceOfVideoMetadataResponseOneOf1.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoMetadataResponseOneOf1CWProxy get copyWith =>
      _$VideoMetadataResponseOneOf1CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoMetadataResponseOneOf1 _$VideoMetadataResponseOneOf1FromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VideoMetadataResponseOneOf1',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['genres', 'kind', 'plot', 'title']);
    final val = VideoMetadataResponseOneOf1(
      countryOfOrigin: $checkedConvert(
        'country_of_origin',
        (v) => v as String?,
      ),
      genres: $checkedConvert(
        'genres',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      kind: $checkedConvert(
        'kind',
        (v) => $enumDecode(
          _$VideoMetadataResponseOneOf1KindEnumEnumMap,
          v,
          unknownValue:
              VideoMetadataResponseOneOf1KindEnum.unknownDefaultOpenApi,
        ),
      ),
      plot: $checkedConvert('plot', (v) => v as String),
      releaseDate: $checkedConvert(
        'release_date',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      title: $checkedConvert('title', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'countryOfOrigin': 'country_of_origin',
    'releaseDate': 'release_date',
  },
);

Map<String, dynamic> _$VideoMetadataResponseOneOf1ToJson(
  VideoMetadataResponseOneOf1 instance,
) => <String, dynamic>{
  'country_of_origin': ?instance.countryOfOrigin,
  'genres': instance.genres,
  'kind': _$VideoMetadataResponseOneOf1KindEnumEnumMap[instance.kind]!,
  'plot': instance.plot,
  'release_date': ?instance.releaseDate?.toIso8601String(),
  'title': instance.title,
};

const _$VideoMetadataResponseOneOf1KindEnumEnumMap = {
  VideoMetadataResponseOneOf1KindEnum.movie: 'movie',
  VideoMetadataResponseOneOf1KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
