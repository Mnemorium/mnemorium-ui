//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/medium_response.dart';
import 'package:ui/data/generated_api/model/album_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'album_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AlbumResponse {
  /// Returns a new [AlbumResponse] instance.
  AlbumResponse({
    required this.links,

    this.coverImageId,

    required this.genres,

    required this.id,

    required this.mediums,

    required this.name,

    this.productionType,

    this.releaseDate,

    required this.trackCount,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final AlbumLinks links;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'mediums', required: true, includeIfNull: false)
  final List<MediumResponse> mediums;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'production_type', required: false, includeIfNull: false)
  final String? productionType;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  // minimum: 0
  @JsonKey(name: r'track_count', required: true, includeIfNull: false)
  final int trackCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlbumResponse &&
          other.links == links &&
          other.coverImageId == coverImageId &&
          other.genres == genres &&
          other.id == id &&
          other.mediums == mediums &&
          other.name == name &&
          other.productionType == productionType &&
          other.releaseDate == releaseDate &&
          other.trackCount == trackCount;

  @override
  int get hashCode =>
      links.hashCode +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      genres.hashCode +
      id.hashCode +
      mediums.hashCode +
      name.hashCode +
      (productionType == null ? 0 : productionType.hashCode) +
      (releaseDate == null ? 0 : releaseDate.hashCode) +
      trackCount.hashCode;

  factory AlbumResponse.fromJson(Map<String, dynamic> json) =>
      _$AlbumResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
