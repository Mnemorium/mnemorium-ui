//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_group_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_group_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicGroupResponse {
  /// Returns a new [MusicGroupResponse] instance.
  MusicGroupResponse({
    required this.links,

    this.coverImageId,

    required this.id,

    required this.name,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final MusicGroupLinks links;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicGroupResponse &&
          other.links == links &&
          other.coverImageId == coverImageId &&
          other.id == id &&
          other.name == name;

  @override
  int get hashCode =>
      links.hashCode +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      id.hashCode +
      name.hashCode;

  factory MusicGroupResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicGroupResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicGroupResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
