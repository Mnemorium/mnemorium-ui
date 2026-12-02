//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_reference_response.dart';
import 'package:ui/data/generated_api/model/music_medium_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_edition_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicEditionResponse {
  /// Returns a new [MusicEditionResponse] instance.
  MusicEditionResponse({
    this.country,

    required this.mediums,

    required this.reference,

    this.releaseDate,

    this.status,

    required this.title,
  });

  @JsonKey(name: r'country', required: false, includeIfNull: false)
  final String? country;

  @JsonKey(name: r'mediums', required: true, includeIfNull: false)
  final List<MusicMediumResponse> mediums;

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final MusicReferenceResponse reference;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @JsonKey(name: r'status', required: false, includeIfNull: false)
  final String? status;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicEditionResponse &&
          other.country == country &&
          other.mediums == mediums &&
          other.reference == reference &&
          other.releaseDate == releaseDate &&
          other.status == status &&
          other.title == title;

  @override
  int get hashCode =>
      (country == null ? 0 : country.hashCode) +
      mediums.hashCode +
      reference.hashCode +
      (releaseDate == null ? 0 : releaseDate.hashCode) +
      (status == null ? 0 : status.hashCode) +
      title.hashCode;

  factory MusicEditionResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicEditionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicEditionResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
