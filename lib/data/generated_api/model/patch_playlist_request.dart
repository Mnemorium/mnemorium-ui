//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/add_playlist_track_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_playlist_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchPlaylistRequest {
  /// Returns a new [PatchPlaylistRequest] instance.
  PatchPlaylistRequest({
    this.addTrack,

    this.coverImageId,

    this.isPublic,

    this.name,
  });

  @JsonKey(name: r'add_track', required: false, includeIfNull: false)
  final AddPlaylistTrackRequest? addTrack;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'is_public', required: false, includeIfNull: false)
  final bool? isPublic;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchPlaylistRequest &&
          other.addTrack == addTrack &&
          other.coverImageId == coverImageId &&
          other.isPublic == isPublic &&
          other.name == name;

  @override
  int get hashCode =>
      (addTrack == null ? 0 : addTrack.hashCode) +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (isPublic == null ? 0 : isPublic.hashCode) +
      (name == null ? 0 : name.hashCode);

  factory PatchPlaylistRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchPlaylistRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchPlaylistRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
