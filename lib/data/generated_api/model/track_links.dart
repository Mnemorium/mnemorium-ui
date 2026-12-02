//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'track_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TrackLinks {
  /// Returns a new [TrackLinks] instance.
  TrackLinks({required this.album, required this.medium, required this.self});

  @JsonKey(name: r'album', required: true, includeIfNull: false)
  final Link album;

  @JsonKey(name: r'medium', required: true, includeIfNull: false)
  final Link medium;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrackLinks &&
          other.album == album &&
          other.medium == medium &&
          other.self == self;

  @override
  int get hashCode => album.hashCode + medium.hashCode + self.hashCode;

  factory TrackLinks.fromJson(Map<String, dynamic> json) =>
      _$TrackLinksFromJson(json);

  Map<String, dynamic> toJson() => _$TrackLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
