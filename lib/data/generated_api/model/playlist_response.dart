//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/playlist_links.dart';
import 'package:ui/data/generated_api/model/playlist_track_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlaylistResponse {
  /// Returns a new [PlaylistResponse] instance.
  PlaylistResponse({
    required this.links,

    this.coverImageId,

    required this.createdAt,

    required this.id,

    required this.isPublic,

    required this.lastModifiedAt,

    required this.name,

    required this.ownerId,

    required this.trackCount,

    required this.tracks,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final PlaylistLinks links;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'created_at', required: true, includeIfNull: false)
  final DateTime createdAt;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'is_public', required: true, includeIfNull: false)
  final bool isPublic;

  @JsonKey(name: r'last_modified_at', required: true, includeIfNull: false)
  final DateTime lastModifiedAt;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'owner_id', required: true, includeIfNull: false)
  final int ownerId;

  // minimum: 0
  @JsonKey(name: r'track_count', required: true, includeIfNull: false)
  final int trackCount;

  @JsonKey(name: r'tracks', required: true, includeIfNull: false)
  final List<PlaylistTrackResponse> tracks;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaylistResponse &&
          other.links == links &&
          other.coverImageId == coverImageId &&
          other.createdAt == createdAt &&
          other.id == id &&
          other.isPublic == isPublic &&
          other.lastModifiedAt == lastModifiedAt &&
          other.name == name &&
          other.ownerId == ownerId &&
          other.trackCount == trackCount &&
          other.tracks == tracks;

  @override
  int get hashCode =>
      links.hashCode +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      createdAt.hashCode +
      id.hashCode +
      isPublic.hashCode +
      lastModifiedAt.hashCode +
      name.hashCode +
      ownerId.hashCode +
      trackCount.hashCode +
      tracks.hashCode;

  factory PlaylistResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaylistResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
