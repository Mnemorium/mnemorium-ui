//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/video_candidate_response_one_of.dart';
import 'package:ui/data/generated_api/model/video_candidate_response_one_of1.dart';
import 'package:ui/data/generated_api/model/video_reference_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_candidate_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoCandidateResponse {
  /// Returns a new [VideoCandidateResponse] instance.
  VideoCandidateResponse({
    required this.kind,

    required this.reference,

    required this.title,

    this.year,
  });

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VideoCandidateResponseKindEnum.unknownDefaultOpenApi,
  )
  final VideoCandidateResponseKindEnum kind;

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final VideoReferenceResponse reference;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  // minimum: 0
  @JsonKey(name: r'year', required: false, includeIfNull: false)
  final int? year;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoCandidateResponse &&
          other.kind == kind &&
          other.reference == reference &&
          other.title == title &&
          other.year == year;

  @override
  int get hashCode =>
      kind.hashCode +
      reference.hashCode +
      title.hashCode +
      (year == null ? 0 : year.hashCode);

  factory VideoCandidateResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoCandidateResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoCandidateResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum VideoCandidateResponseKindEnum {
  @JsonValue(r'series')
  series(r'series'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VideoCandidateResponseKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
