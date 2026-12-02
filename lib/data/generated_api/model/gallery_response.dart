//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/gallery_item_response.dart';
import 'package:ui/data/generated_api/model/gallery_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gallery_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GalleryResponse {
  /// Returns a new [GalleryResponse] instance.
  GalleryResponse({
    required this.links,

    required this.createdAt,

    required this.id,

    required this.isPublic,

    required this.itemCount,

    required this.items,

    required this.lastModifiedAt,

    required this.name,

    this.ownerId,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final GalleryLinks links;

  @JsonKey(name: r'created_at', required: true, includeIfNull: false)
  final DateTime createdAt;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'is_public', required: true, includeIfNull: false)
  final bool isPublic;

  // minimum: 0
  @JsonKey(name: r'item_count', required: true, includeIfNull: false)
  final int itemCount;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<GalleryItemResponse> items;

  @JsonKey(name: r'last_modified_at', required: true, includeIfNull: false)
  final DateTime lastModifiedAt;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'owner_id', required: false, includeIfNull: false)
  final int? ownerId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GalleryResponse &&
          other.links == links &&
          other.createdAt == createdAt &&
          other.id == id &&
          other.isPublic == isPublic &&
          other.itemCount == itemCount &&
          other.items == items &&
          other.lastModifiedAt == lastModifiedAt &&
          other.name == name &&
          other.ownerId == ownerId;

  @override
  int get hashCode =>
      links.hashCode +
      createdAt.hashCode +
      id.hashCode +
      isPublic.hashCode +
      itemCount.hashCode +
      items.hashCode +
      lastModifiedAt.hashCode +
      name.hashCode +
      (ownerId == null ? 0 : ownerId.hashCode);

  factory GalleryResponse.fromJson(Map<String, dynamic> json) =>
      _$GalleryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GalleryResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
