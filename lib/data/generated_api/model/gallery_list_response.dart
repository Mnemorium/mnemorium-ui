//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/gallery_list_links.dart';
import 'package:ui/data/generated_api/model/gallery_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gallery_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GalleryListResponse {
  /// Returns a new [GalleryListResponse] instance.
  GalleryListResponse({required this.links, required this.items});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final GalleryListLinks links;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<GalleryResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GalleryListResponse &&
          other.links == links &&
          other.items == items;

  @override
  int get hashCode => links.hashCode + items.hashCode;

  factory GalleryListResponse.fromJson(Map<String, dynamic> json) =>
      _$GalleryListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GalleryListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
