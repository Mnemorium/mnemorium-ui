//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_reference_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_candidate_response_one_of.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicCandidateResponseOneOf {
  /// Returns a new [MusicCandidateResponseOneOf] instance.
  MusicCandidateResponseOneOf({
    this.group,

    required this.kind,

    required this.reference,

    required this.title,

    this.year,
  });

  @JsonKey(name: r'group', required: false, includeIfNull: false)
  final String? group;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MusicCandidateResponseOneOfKindEnum.unknownDefaultOpenApi,
  )
  final MusicCandidateResponseOneOfKindEnum kind;

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final MusicReferenceResponse reference;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  // minimum: 0
  @JsonKey(name: r'year', required: false, includeIfNull: false)
  final int? year;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicCandidateResponseOneOf &&
          other.group == group &&
          other.kind == kind &&
          other.reference == reference &&
          other.title == title &&
          other.year == year;

  @override
  int get hashCode =>
      (group == null ? 0 : group.hashCode) +
      kind.hashCode +
      reference.hashCode +
      title.hashCode +
      (year == null ? 0 : year.hashCode);

  factory MusicCandidateResponseOneOf.fromJson(Map<String, dynamic> json) =>
      _$MusicCandidateResponseOneOfFromJson(json);

  Map<String, dynamic> toJson() => _$MusicCandidateResponseOneOfToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicCandidateResponseOneOfKindEnum {
  @JsonValue(r'album')
  album(r'album'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicCandidateResponseOneOfKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
