//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/artist_credit_response.dart';
import 'package:ui/data/generated_api/model/music_edition_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_metadata_response_one_of.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicMetadataResponseOneOf {
  /// Returns a new [MusicMetadataResponseOneOf] instance.
  MusicMetadataResponseOneOf({
    required this.artistCredits,

    required this.editions,

    this.firstReleaseDate,

    required this.genres,

    required this.kind,

    this.productionType,

    required this.title,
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
    unknownEnumValue: MusicMetadataResponseOneOfKindEnum.unknownDefaultOpenApi,
  )
  final MusicMetadataResponseOneOfKindEnum kind;

  @JsonKey(name: r'production_type', required: false, includeIfNull: false)
  final String? productionType;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicMetadataResponseOneOf &&
          other.artistCredits == artistCredits &&
          other.editions == editions &&
          other.firstReleaseDate == firstReleaseDate &&
          other.genres == genres &&
          other.kind == kind &&
          other.productionType == productionType &&
          other.title == title;

  @override
  int get hashCode =>
      artistCredits.hashCode +
      editions.hashCode +
      (firstReleaseDate == null ? 0 : firstReleaseDate.hashCode) +
      genres.hashCode +
      kind.hashCode +
      (productionType == null ? 0 : productionType.hashCode) +
      title.hashCode;

  factory MusicMetadataResponseOneOf.fromJson(Map<String, dynamic> json) =>
      _$MusicMetadataResponseOneOfFromJson(json);

  Map<String, dynamic> toJson() => _$MusicMetadataResponseOneOfToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum MusicMetadataResponseOneOfKindEnum {
  @JsonValue(r'album')
  album(r'album'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicMetadataResponseOneOfKindEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
