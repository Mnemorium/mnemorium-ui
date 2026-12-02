//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/video_metadata_response_one_of2.dart';
import 'package:ui/data/generated_api/model/video_metadata_response_one_of1.dart';
import 'package:ui/data/generated_api/model/video_metadata_response_one_of.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_metadata_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoMetadataResponse {
  /// Returns a new [VideoMetadataResponse] instance.
  VideoMetadataResponse({
    this.airDate,

    required this.episode,

    required this.kind,

    required this.plot,

    required this.season,

    required this.title,

    this.countryOfOrigin,

    required this.genres,

    this.releaseDate,

    this.firstAirDate,
  });

  @JsonKey(name: r'air_date', required: false, includeIfNull: false)
  final DateTime? airDate;

  // minimum: 0
  @JsonKey(name: r'episode', required: true, includeIfNull: false)
  final int episode;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VideoMetadataResponseKindEnum.unknownDefaultOpenApi,
  )
  final VideoMetadataResponseKindEnum kind;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  // minimum: 0
  @JsonKey(name: r'season', required: true, includeIfNull: false)
  final int season;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @JsonKey(name: r'first_air_date', required: false, includeIfNull: false)
  final DateTime? firstAirDate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoMetadataResponse &&
          other.airDate == airDate &&
          other.episode == episode &&
          other.kind == kind &&
          other.plot == plot &&
          other.season == season &&
          other.title == title &&
          other.countryOfOrigin == countryOfOrigin &&
          other.genres == genres &&
          other.releaseDate == releaseDate &&
          other.firstAirDate == firstAirDate;

  @override
  int get hashCode =>
      (airDate == null ? 0 : airDate.hashCode) +
      episode.hashCode +
      kind.hashCode +
      plot.hashCode +
      season.hashCode +
      title.hashCode +
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      genres.hashCode +
      (releaseDate == null ? 0 : releaseDate.hashCode) +
      (firstAirDate == null ? 0 : firstAirDate.hashCode);

  factory VideoMetadataResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoMetadataResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum VideoMetadataResponseKindEnum {
  @JsonValue(r'series')
  series(r'series'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VideoMetadataResponseKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
