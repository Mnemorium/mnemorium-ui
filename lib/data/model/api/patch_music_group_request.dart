//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_music_group_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchMusicGroupRequest {
  /// Returns a new [PatchMusicGroupRequest] instance.
  PatchMusicGroupRequest({this.coverImageId, this.name});

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchMusicGroupRequest &&
          other.coverImageId == coverImageId &&
          other.name == name;

  @override
  int get hashCode =>
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (name == null ? 0 : name.hashCode);

  factory PatchMusicGroupRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchMusicGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchMusicGroupRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
