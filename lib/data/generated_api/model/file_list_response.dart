//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/file_response.dart';
import 'package:ui/data/generated_api/model/file_list_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FileListResponse {
  /// Returns a new [FileListResponse] instance.
  FileListResponse({required this.links, required this.items});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final FileListLinks links;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<FileResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FileListResponse && other.links == links && other.items == items;

  @override
  int get hashCode => links.hashCode + items.hashCode;

  factory FileListResponse.fromJson(Map<String, dynamic> json) =>
      _$FileListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FileListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
