//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_playlist_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostPlaylistRequest {
  /// Returns a new [PostPlaylistRequest] instance.
  PostPlaylistRequest({this.coverImageId, this.isPublic, required this.name});

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'is_public', required: false, includeIfNull: false)
  final bool? isPublic;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostPlaylistRequest &&
          other.coverImageId == coverImageId &&
          other.isPublic == isPublic &&
          other.name == name;

  @override
  int get hashCode =>
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      isPublic.hashCode +
      name.hashCode;

  factory PostPlaylistRequest.fromJson(Map<String, dynamic> json) =>
      _$PostPlaylistRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostPlaylistRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
