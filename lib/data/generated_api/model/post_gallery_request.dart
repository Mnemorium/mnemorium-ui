//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_gallery_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostGalleryRequest {
  /// Returns a new [PostGalleryRequest] instance.
  PostGalleryRequest({this.isPublic, required this.name});

  @JsonKey(name: r'is_public', required: false, includeIfNull: false)
  final bool? isPublic;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostGalleryRequest &&
          other.isPublic == isPublic &&
          other.name == name;

  @override
  int get hashCode => isPublic.hashCode + name.hashCode;

  factory PostGalleryRequest.fromJson(Map<String, dynamic> json) =>
      _$PostGalleryRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostGalleryRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
