//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/track_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'track_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TrackResponse {
  /// Returns a new [TrackResponse] instance.
  TrackResponse({
    required this.links,

    required this.albumId,

    required this.fileId,

    required this.id,

    this.isrcCode,

    required this.mediumIndex,

    this.name,

    required this.recordingId,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final TrackLinks links;

  @JsonKey(name: r'album_id', required: true, includeIfNull: false)
  final int albumId;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  // minimum: 0
  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'isrc_code', required: false, includeIfNull: false)
  final String? isrcCode;

  // minimum: 0
  @JsonKey(name: r'medium_index', required: true, includeIfNull: false)
  final int mediumIndex;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @JsonKey(name: r'recording_id', required: true, includeIfNull: false)
  final int recordingId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrackResponse &&
          other.links == links &&
          other.albumId == albumId &&
          other.fileId == fileId &&
          other.id == id &&
          other.isrcCode == isrcCode &&
          other.mediumIndex == mediumIndex &&
          other.name == name &&
          other.recordingId == recordingId;

  @override
  int get hashCode =>
      links.hashCode +
      albumId.hashCode +
      fileId.hashCode +
      id.hashCode +
      (isrcCode == null ? 0 : isrcCode.hashCode) +
      mediumIndex.hashCode +
      (name == null ? 0 : name.hashCode) +
      recordingId.hashCode;

  factory TrackResponse.fromJson(Map<String, dynamic> json) =>
      _$TrackResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TrackResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
