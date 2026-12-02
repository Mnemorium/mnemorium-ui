//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_reference_response.dart';
import 'package:ui/data/generated_api/model/music_medium_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_candidate_response_one_of2.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicCandidateResponseOneOf2 {
  /// Returns a new [MusicCandidateResponseOneOf2] instance.
  MusicCandidateResponseOneOf2({
    this.album,

    this.group,

    required this.kind,

    required this.mediums,

    required this.reference,

    this.status,

    required this.title,

    this.year,
  });

  @JsonKey(name: r'album', required: false, includeIfNull: false)
  final MusicReferenceResponse? album;

  @JsonKey(name: r'group', required: false, includeIfNull: false)
  final String? group;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue:
        MusicCandidateResponseOneOf2KindEnum.unknownDefaultOpenApi,
  )
  final MusicCandidateResponseOneOf2KindEnum kind;

  @JsonKey(name: r'mediums', required: true, includeIfNull: false)
  final List<MusicMediumResponse> mediums;

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final MusicReferenceResponse reference;

  @JsonKey(name: r'status', required: false, includeIfNull: false)
  final String? status;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  // minimum: 0
  @JsonKey(name: r'year', required: false, includeIfNull: false)
  final int? year;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicCandidateResponseOneOf2 &&
          other.album == album &&
          other.group == group &&
          other.kind == kind &&
          other.mediums == mediums &&
          other.reference == reference &&
          other.status == status &&
          other.title == title &&
          other.year == year;

  @override
  int get hashCode =>
      (album == null ? 0 : album.hashCode) +
      (group == null ? 0 : group.hashCode) +
      kind.hashCode +
      mediums.hashCode +
      reference.hashCode +
      (status == null ? 0 : status.hashCode) +
      title.hashCode +
      (year == null ? 0 : year.hashCode);

  factory MusicCandidateResponseOneOf2.fromJson(Map<String, dynamic> json) =>
      _$MusicCandidateResponseOneOf2FromJson(json);

  Map<String, dynamic> toJson() => _$MusicCandidateResponseOneOf2ToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicCandidateResponseOneOf2KindEnum {
  @JsonValue(r'release')
  release(r'release'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicCandidateResponseOneOf2KindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
