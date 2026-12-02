//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'album_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AlbumLinks {
  /// Returns a new [AlbumLinks] instance.
  AlbumLinks({this.cover, required this.group, required this.self});

  @JsonKey(name: r'cover', required: false, includeIfNull: false)
  final Link? cover;

  @JsonKey(name: r'group', required: true, includeIfNull: false)
  final Link group;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlbumLinks &&
          other.cover == cover &&
          other.group == group &&
          other.self == self;

  @override
  int get hashCode =>
      (cover == null ? 0 : cover.hashCode) + group.hashCode + self.hashCode;

  factory AlbumLinks.fromJson(Map<String, dynamic> json) =>
      _$AlbumLinksFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
