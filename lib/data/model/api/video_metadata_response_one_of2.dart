//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_metadata_response_one_of2.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoMetadataResponseOneOf2 {
  /// Returns a new [VideoMetadataResponseOneOf2] instance.
  VideoMetadataResponseOneOf2({
    this.countryOfOrigin,

    this.firstAirDate,

    required this.genres,

    required this.kind,

    required this.plot,

    required this.title,
  });

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'first_air_date', required: false, includeIfNull: false)
  final DateTime? firstAirDate;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VideoMetadataResponseOneOf2KindEnum.unknownDefaultOpenApi,
  )
  final VideoMetadataResponseOneOf2KindEnum kind;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoMetadataResponseOneOf2 &&
          other.countryOfOrigin == countryOfOrigin &&
          other.firstAirDate == firstAirDate &&
          other.genres == genres &&
          other.kind == kind &&
          other.plot == plot &&
          other.title == title;

  @override
  int get hashCode =>
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      (firstAirDate == null ? 0 : firstAirDate.hashCode) +
      genres.hashCode +
      kind.hashCode +
      plot.hashCode +
      title.hashCode;

  factory VideoMetadataResponseOneOf2.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataResponseOneOf2FromJson(json);

  Map<String, dynamic> toJson() => _$VideoMetadataResponseOneOf2ToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum VideoMetadataResponseOneOf2KindEnum {
  @JsonValue(r'series')
  series(r'series'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VideoMetadataResponseOneOf2KindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
