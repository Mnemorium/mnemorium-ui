//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/gallery_item_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_gallery_item_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostGalleryItemRequest {
  /// Returns a new [PostGalleryItemRequest] instance.
  PostGalleryItemRequest({required this.mediaId, required this.type});

  @JsonKey(name: r'media_id', required: true, includeIfNull: false)
  final int mediaId;

  @JsonKey(
    name: r'type',
    required: true,
    includeIfNull: false,
    unknownEnumValue: GalleryItemType.unknownDefaultOpenApi,
  )
  final GalleryItemType type;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostGalleryItemRequest &&
          other.mediaId == mediaId &&
          other.type == type;

  @override
  int get hashCode => mediaId.hashCode + type.hashCode;

  factory PostGalleryItemRequest.fromJson(Map<String, dynamic> json) =>
      _$PostGalleryItemRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostGalleryItemRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
