//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_candidate_response_one_of2.dart';
import 'package:ui/data/generated_api/model/music_reference_response.dart';
import 'package:ui/data/generated_api/model/music_medium_response.dart';
import 'package:ui/data/generated_api/model/music_candidate_response_one_of1.dart';
import 'package:ui/data/generated_api/model/music_candidate_response_one_of.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_candidate_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicCandidateResponse {
  /// Returns a new [MusicCandidateResponse] instance.
  MusicCandidateResponse({
    this.group,

    required this.kind,

    required this.reference,

    required this.title,

    this.year,

    this.album,

    required this.mediums,

    this.status,
  });

  @JsonKey(name: r'group', required: false, includeIfNull: false)
  final String? group;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MusicCandidateResponseKindEnum.unknownDefaultOpenApi,
  )
  final MusicCandidateResponseKindEnum kind;

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final MusicReferenceResponse reference;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  // minimum: 0
  @JsonKey(name: r'year', required: false, includeIfNull: false)
  final int? year;

  @JsonKey(name: r'album', required: false, includeIfNull: false)
  final MusicReferenceResponse? album;

  @JsonKey(name: r'mediums', required: true, includeIfNull: false)
  final List<MusicMediumResponse> mediums;

  @JsonKey(name: r'status', required: false, includeIfNull: false)
  final String? status;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicCandidateResponse &&
          other.group == group &&
          other.kind == kind &&
          other.reference == reference &&
          other.title == title &&
          other.year == year &&
          other.album == album &&
          other.mediums == mediums &&
          other.status == status;

  @override
  int get hashCode =>
      (group == null ? 0 : group.hashCode) +
      kind.hashCode +
      reference.hashCode +
      title.hashCode +
      (year == null ? 0 : year.hashCode) +
      (album == null ? 0 : album.hashCode) +
      mediums.hashCode +
      (status == null ? 0 : status.hashCode);

  factory MusicCandidateResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicCandidateResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicCandidateResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicCandidateResponseKindEnum {
  @JsonValue(r'release')
  release(r'release'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicCandidateResponseKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
