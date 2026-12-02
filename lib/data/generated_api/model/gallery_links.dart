//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gallery_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GalleryLinks {
  /// Returns a new [GalleryLinks] instance.
  GalleryLinks({required this.items, required this.self});

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final Link items;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GalleryLinks && other.items == items && other.self == self;

  @override
  int get hashCode => items.hashCode + self.hashCode;

  factory GalleryLinks.fromJson(Map<String, dynamic> json) =>
      _$GalleryLinksFromJson(json);

  Map<String, dynamic> toJson() => _$GalleryLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
