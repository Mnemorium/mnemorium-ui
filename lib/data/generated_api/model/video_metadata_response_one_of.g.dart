// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_metadata_response_one_of.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoMetadataResponseOneOfCWProxy {
  VideoMetadataResponseOneOf airDate(DateTime? airDate);

  VideoMetadataResponseOneOf episode(int episode);

  VideoMetadataResponseOneOf kind(VideoMetadataResponseOneOfKindEnum kind);

  VideoMetadataResponseOneOf plot(String plot);

  VideoMetadataResponseOneOf season(int season);

  VideoMetadataResponseOneOf title(String title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponseOneOf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponseOneOf(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoMetadataResponseOneOf call({
    DateTime? airDate,
    int episode,
    VideoMetadataResponseOneOfKindEnum kind,
    String plot,
    int season,
    String title,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoMetadataResponseOneOf.copyWith(...)` or call `instanceOfVideoMetadataResponseOneOf.copyWith.fieldName(value)` for a single field.
class _$VideoMetadataResponseOneOfCWProxyImpl
    implements _$VideoMetadataResponseOneOfCWProxy {
  const _$VideoMetadataResponseOneOfCWProxyImpl(this._value);

  final VideoMetadataResponseOneOf _value;

  @override
  VideoMetadataResponseOneOf airDate(DateTime? airDate) =>
      call(airDate: airDate);

  @override
  VideoMetadataResponseOneOf episode(int episode) => call(episode: episode);

  @override
  VideoMetadataResponseOneOf kind(VideoMetadataResponseOneOfKindEnum kind) =>
      call(kind: kind);

  @override
  VideoMetadataResponseOneOf plot(String plot) => call(plot: plot);

  @override
  VideoMetadataResponseOneOf season(int season) => call(season: season);

  @override
  VideoMetadataResponseOneOf title(String title) => call(title: title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponseOneOf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponseOneOf(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoMetadataResponseOneOf call({
    Object? airDate = const $CopyWithPlaceholder(),
    Object? episode = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? season = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
  }) {
    return VideoMetadataResponseOneOf(
      airDate: airDate == const $CopyWithPlaceholder()
          ? _value.airDate
          // ignore: cast_nullable_to_non_nullable
          : airDate as DateTime?,
      episode: episode == const $CopyWithPlaceholder() || episode == null
          ? _value.episode
          // ignore: cast_nullable_to_non_nullable
          : episode as int,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as VideoMetadataResponseOneOfKindEnum,
      plot: plot == const $CopyWithPlaceholder() || plot == null
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String,
      season: season == const $CopyWithPlaceholder() || season == null
          ? _value.season
          // ignore: cast_nullable_to_non_nullable
          : season as int,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
    );
  }
}

extension $VideoMetadataResponseOneOfCopyWith on VideoMetadataResponseOneOf {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoMetadataResponseOneOf.copyWith(...)` or `instanceOfVideoMetadataResponseOneOf.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoMetadataResponseOneOfCWProxy get copyWith =>
      _$VideoMetadataResponseOneOfCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoMetadataResponseOneOf _$VideoMetadataResponseOneOfFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoMetadataResponseOneOf', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['episode', 'kind', 'plot', 'season', 'title'],
  );
  final val = VideoMetadataResponseOneOf(
    airDate: $checkedConvert(
      'air_date',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    episode: $checkedConvert('episode', (v) => (v as num).toInt()),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$VideoMetadataResponseOneOfKindEnumEnumMap,
        v,
        unknownValue: VideoMetadataResponseOneOfKindEnum.unknownDefaultOpenApi,
      ),
    ),
    plot: $checkedConvert('plot', (v) => v as String),
    season: $checkedConvert('season', (v) => (v as num).toInt()),
    title: $checkedConvert('title', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'airDate': 'air_date'});

Map<String, dynamic> _$VideoMetadataResponseOneOfToJson(
  VideoMetadataResponseOneOf instance,
) => <String, dynamic>{
  'air_date': ?instance.airDate?.toIso8601String(),
  'episode': instance.episode,
  'kind': _$VideoMetadataResponseOneOfKindEnumEnumMap[instance.kind]!,
  'plot': instance.plot,
  'season': instance.season,
  'title': instance.title,
};

const _$VideoMetadataResponseOneOfKindEnumEnumMap = {
  VideoMetadataResponseOneOfKindEnum.episode: 'episode',
  VideoMetadataResponseOneOfKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
