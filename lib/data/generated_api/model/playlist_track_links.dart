//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_track_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlaylistTrackLinks {
  /// Returns a new [PlaylistTrackLinks] instance.
  PlaylistTrackLinks({required this.playlist, required this.self});

  @JsonKey(name: r'playlist', required: true, includeIfNull: false)
  final Link playlist;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaylistTrackLinks &&
          other.playlist == playlist &&
          other.self == self;

  @override
  int get hashCode => playlist.hashCode + self.hashCode;

  factory PlaylistTrackLinks.fromJson(Map<String, dynamic> json) =>
      _$PlaylistTrackLinksFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistTrackLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
