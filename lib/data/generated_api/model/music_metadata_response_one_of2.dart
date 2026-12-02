//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/artist_credit_response.dart';
import 'package:ui/data/generated_api/model/music_reference_response.dart';
import 'package:ui/data/generated_api/model/music_edition_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_metadata_response_one_of2.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicMetadataResponseOneOf2 {
  /// Returns a new [MusicMetadataResponseOneOf2] instance.
  MusicMetadataResponseOneOf2({
    this.album,

    required this.artistCredits,

    required this.edition,

    required this.genres,

    required this.kind,
  });

  @JsonKey(name: r'album', required: false, includeIfNull: false)
  final MusicReferenceResponse? album;

  @JsonKey(name: r'artist_credits', required: true, includeIfNull: false)
  final List<ArtistCreditResponse> artistCredits;

  @JsonKey(name: r'edition', required: true, includeIfNull: false)
  final MusicEditionResponse edition;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MusicMetadataResponseOneOf2KindEnum.unknownDefaultOpenApi,
  )
  final MusicMetadataResponseOneOf2KindEnum kind;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicMetadataResponseOneOf2 &&
          other.album == album &&
          other.artistCredits == artistCredits &&
          other.edition == edition &&
          other.genres == genres &&
          other.kind == kind;

  @override
  int get hashCode =>
      (album == null ? 0 : album.hashCode) +
      artistCredits.hashCode +
      edition.hashCode +
      genres.hashCode +
      kind.hashCode;

  factory MusicMetadataResponseOneOf2.fromJson(Map<String, dynamic> json) =>
      _$MusicMetadataResponseOneOf2FromJson(json);

  Map<String, dynamic> toJson() => _$MusicMetadataResponseOneOf2ToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicMetadataResponseOneOf2KindEnum {
  @JsonValue(r'release')
  release(r'release'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicMetadataResponseOneOf2KindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
