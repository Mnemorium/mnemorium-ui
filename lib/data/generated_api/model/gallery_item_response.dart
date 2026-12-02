//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/gallery_item_type.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gallery_item_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GalleryItemResponse {
  /// Returns a new [GalleryItemResponse] instance.
  GalleryItemResponse({
    required this.links,

    required this.addedAt,

    required this.fileId,

    required this.id,

    required this.mediaId,

    required this.name,

    required this.type,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'added_at', required: true, includeIfNull: false)
  final DateTime addedAt;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'media_id', required: true, includeIfNull: false)
  final int mediaId;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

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
      other is GalleryItemResponse &&
          other.links == links &&
          other.addedAt == addedAt &&
          other.fileId == fileId &&
          other.id == id &&
          other.mediaId == mediaId &&
          other.name == name &&
          other.type == type;

  @override
  int get hashCode =>
      links.hashCode +
      addedAt.hashCode +
      fileId.hashCode +
      id.hashCode +
      mediaId.hashCode +
      name.hashCode +
      type.hashCode;

  factory GalleryItemResponse.fromJson(Map<String, dynamic> json) =>
      _$GalleryItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GalleryItemResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
