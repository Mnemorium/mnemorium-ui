//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/playlist_track_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_track_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlaylistTrackResponse {
  /// Returns a new [PlaylistTrackResponse] instance.
  PlaylistTrackResponse({
    required this.links,

    required this.fileId,

    required this.id,

    this.isrcCode,

    this.name,

    required this.recordingId,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final PlaylistTrackLinks links;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  // minimum: 0
  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'isrc_code', required: false, includeIfNull: false)
  final String? isrcCode;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @JsonKey(name: r'recording_id', required: true, includeIfNull: false)
  final int recordingId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaylistTrackResponse &&
          other.links == links &&
          other.fileId == fileId &&
          other.id == id &&
          other.isrcCode == isrcCode &&
          other.name == name &&
          other.recordingId == recordingId;

  @override
  int get hashCode =>
      links.hashCode +
      fileId.hashCode +
      id.hashCode +
      (isrcCode == null ? 0 : isrcCode.hashCode) +
      (name == null ? 0 : name.hashCode) +
      recordingId.hashCode;

  factory PlaylistTrackResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaylistTrackResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistTrackResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
