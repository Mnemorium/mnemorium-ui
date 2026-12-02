//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlaylistLinks {
  /// Returns a new [PlaylistLinks] instance.
  PlaylistLinks({this.cover, required this.self, required this.tracks});

  @JsonKey(name: r'cover', required: false, includeIfNull: false)
  final Link? cover;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @JsonKey(name: r'tracks', required: true, includeIfNull: false)
  final Link tracks;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaylistLinks &&
          other.cover == cover &&
          other.self == self &&
          other.tracks == tracks;

  @override
  int get hashCode =>
      (cover == null ? 0 : cover.hashCode) + self.hashCode + tracks.hashCode;

  factory PlaylistLinks.fromJson(Map<String, dynamic> json) =>
      _$PlaylistLinksFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
