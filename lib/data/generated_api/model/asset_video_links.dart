//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'asset_video_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AssetVideoLinks {
  /// Returns a new [AssetVideoLinks] instance.
  AssetVideoLinks({
    required this.content,

    required this.file,

    required this.self,
  });

  @JsonKey(name: r'content', required: true, includeIfNull: false)
  final Link content;

  @JsonKey(name: r'file', required: true, includeIfNull: false)
  final Link file;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssetVideoLinks &&
          other.content == content &&
          other.file == file &&
          other.self == self;

  @override
  int get hashCode => content.hashCode + file.hashCode + self.hashCode;

  factory AssetVideoLinks.fromJson(Map<String, dynamic> json) =>
      _$AssetVideoLinksFromJson(json);

  Map<String, dynamic> toJson() => _$AssetVideoLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
