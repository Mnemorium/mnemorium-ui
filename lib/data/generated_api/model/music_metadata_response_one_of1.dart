//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/artist_credit_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_metadata_response_one_of1.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicMetadataResponseOneOf1 {
  /// Returns a new [MusicMetadataResponseOneOf1] instance.
  MusicMetadataResponseOneOf1({
    required this.artistCredits,

    required this.genres,

    required this.isrcs,

    required this.kind,

    required this.title,
  });

  @JsonKey(name: r'artist_credits', required: true, includeIfNull: false)
  final List<ArtistCreditResponse> artistCredits;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(name: r'isrcs', required: true, includeIfNull: false)
  final List<String> isrcs;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MusicMetadataResponseOneOf1KindEnum.unknownDefaultOpenApi,
  )
  final MusicMetadataResponseOneOf1KindEnum kind;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicMetadataResponseOneOf1 &&
          other.artistCredits == artistCredits &&
          other.genres == genres &&
          other.isrcs == isrcs &&
          other.kind == kind &&
          other.title == title;

  @override
  int get hashCode =>
      artistCredits.hashCode +
      genres.hashCode +
      isrcs.hashCode +
      kind.hashCode +
      title.hashCode;

  factory MusicMetadataResponseOneOf1.fromJson(Map<String, dynamic> json) =>
      _$MusicMetadataResponseOneOf1FromJson(json);

  Map<String, dynamic> toJson() => _$MusicMetadataResponseOneOf1ToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicMetadataResponseOneOf1KindEnum {
  @JsonValue(r'recording')
  recording(r'recording'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicMetadataResponseOneOf1KindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
