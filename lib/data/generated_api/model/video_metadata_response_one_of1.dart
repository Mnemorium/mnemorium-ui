//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_metadata_response_one_of1.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoMetadataResponseOneOf1 {
  /// Returns a new [VideoMetadataResponseOneOf1] instance.
  VideoMetadataResponseOneOf1({
    this.countryOfOrigin,

    required this.genres,

    required this.kind,

    required this.plot,

    this.releaseDate,

    required this.title,
  });

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VideoMetadataResponseOneOf1KindEnum.unknownDefaultOpenApi,
  )
  final VideoMetadataResponseOneOf1KindEnum kind;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoMetadataResponseOneOf1 &&
          other.countryOfOrigin == countryOfOrigin &&
          other.genres == genres &&
          other.kind == kind &&
          other.plot == plot &&
          other.releaseDate == releaseDate &&
          other.title == title;

  @override
  int get hashCode =>
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      genres.hashCode +
      kind.hashCode +
      plot.hashCode +
      (releaseDate == null ? 0 : releaseDate.hashCode) +
      title.hashCode;

  factory VideoMetadataResponseOneOf1.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataResponseOneOf1FromJson(json);

  Map<String, dynamic> toJson() => _$VideoMetadataResponseOneOf1ToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum VideoMetadataResponseOneOf1KindEnum {
  @JsonValue(r'movie')
  movie(r'movie'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VideoMetadataResponseOneOf1KindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
