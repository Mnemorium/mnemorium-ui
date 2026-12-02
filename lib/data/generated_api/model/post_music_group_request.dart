//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_music_group_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostMusicGroupRequest {
  /// Returns a new [PostMusicGroupRequest] instance.
  PostMusicGroupRequest({this.coverImageId, required this.name});

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostMusicGroupRequest &&
          other.coverImageId == coverImageId &&
          other.name == name;

  @override
  int get hashCode =>
      (coverImageId == null ? 0 : coverImageId.hashCode) + name.hashCode;

  factory PostMusicGroupRequest.fromJson(Map<String, dynamic> json) =>
      _$PostMusicGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostMusicGroupRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
