//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/production_type_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_album_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostAlbumRequest {
  /// Returns a new [PostAlbumRequest] instance.
  PostAlbumRequest({
    this.coverImageId,

    this.genres,

    required this.musicGroupId,

    required this.name,

    this.productionType,

    this.releaseDate,
  });

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'genres', required: false, includeIfNull: false)
  final List<String>? genres;

  @JsonKey(name: r'music_group_id', required: true, includeIfNull: false)
  final int musicGroupId;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(
    name: r'production_type',
    required: false,
    includeIfNull: false,
    unknownEnumValue: ProductionTypeRequest.unknownDefaultOpenApi,
  )
  final ProductionTypeRequest? productionType;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostAlbumRequest &&
          other.coverImageId == coverImageId &&
          other.genres == genres &&
          other.musicGroupId == musicGroupId &&
          other.name == name &&
          other.productionType == productionType &&
          other.releaseDate == releaseDate;

  @override
  int get hashCode =>
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (genres == null ? 0 : genres.hashCode) +
      musicGroupId.hashCode +
      name.hashCode +
      (productionType == null ? 0 : productionType.hashCode) +
      (releaseDate == null ? 0 : releaseDate.hashCode);

  factory PostAlbumRequest.fromJson(Map<String, dynamic> json) =>
      _$PostAlbumRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostAlbumRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
