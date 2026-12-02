//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'medium_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MediumLinks {
  /// Returns a new [MediumLinks] instance.
  MediumLinks({required this.album, required this.self, required this.tracks});

  @JsonKey(name: r'album', required: true, includeIfNull: false)
  final Link album;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @JsonKey(name: r'tracks', required: true, includeIfNull: false)
  final Link tracks;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediumLinks &&
          other.album == album &&
          other.self == self &&
          other.tracks == tracks;

  @override
  int get hashCode => album.hashCode + self.hashCode + tracks.hashCode;

  factory MediumLinks.fromJson(Map<String, dynamic> json) =>
      _$MediumLinksFromJson(json);

  Map<String, dynamic> toJson() => _$MediumLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
