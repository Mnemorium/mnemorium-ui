//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_metadata_response_one_of.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoMetadataResponseOneOf {
  /// Returns a new [VideoMetadataResponseOneOf] instance.
  VideoMetadataResponseOneOf({
    this.airDate,

    required this.episode,

    required this.kind,

    required this.plot,

    required this.season,

    required this.title,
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
    unknownEnumValue: VideoMetadataResponseOneOfKindEnum.unknownDefaultOpenApi,
  )
  final VideoMetadataResponseOneOfKindEnum kind;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  // minimum: 0
  @JsonKey(name: r'season', required: true, includeIfNull: false)
  final int season;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoMetadataResponseOneOf &&
          other.airDate == airDate &&
          other.episode == episode &&
          other.kind == kind &&
          other.plot == plot &&
          other.season == season &&
          other.title == title;

  @override
  int get hashCode =>
      (airDate == null ? 0 : airDate.hashCode) +
      episode.hashCode +
      kind.hashCode +
      plot.hashCode +
      season.hashCode +
      title.hashCode;

  factory VideoMetadataResponseOneOf.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataResponseOneOfFromJson(json);

  Map<String, dynamic> toJson() => _$VideoMetadataResponseOneOfToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum VideoMetadataResponseOneOfKindEnum {
  @JsonValue(r'episode')
  episode(r'episode'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VideoMetadataResponseOneOfKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
