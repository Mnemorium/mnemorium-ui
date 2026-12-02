//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_metadata_response_one_of2.dart';
import 'package:ui/data/generated_api/model/artist_credit_response.dart';
import 'package:ui/data/generated_api/model/music_reference_response.dart';
import 'package:ui/data/generated_api/model/music_edition_response.dart';
import 'package:ui/data/generated_api/model/music_metadata_response_one_of.dart';
import 'package:ui/data/generated_api/model/music_metadata_response_one_of1.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_metadata_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicMetadataResponse {
  /// Returns a new [MusicMetadataResponse] instance.
  MusicMetadataResponse({
    required this.artistCredits,

    required this.editions,

    this.firstReleaseDate,

    required this.genres,

    required this.kind,

    this.productionType,

    required this.title,

    required this.isrcs,

    this.album,

    required this.edition,
  });

  @JsonKey(name: r'artist_credits', required: true, includeIfNull: false)
  final List<ArtistCreditResponse> artistCredits;

  @JsonKey(name: r'editions', required: true, includeIfNull: false)
  final List<MusicEditionResponse> editions;

  @JsonKey(name: r'first_release_date', required: false, includeIfNull: false)
  final DateTime? firstReleaseDate;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MusicMetadataResponseKindEnum.unknownDefaultOpenApi,
  )
  final MusicMetadataResponseKindEnum kind;

  @JsonKey(name: r'production_type', required: false, includeIfNull: false)
  final String? productionType;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @JsonKey(name: r'isrcs', required: true, includeIfNull: false)
  final List<String> isrcs;

  @JsonKey(name: r'album', required: false, includeIfNull: false)
  final MusicReferenceResponse? album;

  @JsonKey(name: r'edition', required: true, includeIfNull: false)
  final MusicEditionResponse edition;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicMetadataResponse &&
          other.artistCredits == artistCredits &&
          other.editions == editions &&
          other.firstReleaseDate == firstReleaseDate &&
          other.genres == genres &&
          other.kind == kind &&
          other.productionType == productionType &&
          other.title == title &&
          other.isrcs == isrcs &&
          other.album == album &&
          other.edition == edition;

  @override
  int get hashCode =>
      artistCredits.hashCode +
      editions.hashCode +
      (firstReleaseDate == null ? 0 : firstReleaseDate.hashCode) +
      genres.hashCode +
      kind.hashCode +
      (productionType == null ? 0 : productionType.hashCode) +
      title.hashCode +
      isrcs.hashCode +
      (album == null ? 0 : album.hashCode) +
      edition.hashCode;

  factory MusicMetadataResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicMetadataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicMetadataResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicMetadataResponseKindEnum {
  @JsonValue(r'release')
  release(r'release'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicMetadataResponseKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
