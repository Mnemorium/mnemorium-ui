//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'upload_complete_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UploadCompleteLinks {
  /// Returns a new [UploadCompleteLinks] instance.
  UploadCompleteLinks({required this.file, required this.self});

  @JsonKey(name: r'file', required: true, includeIfNull: false)
  final Link file;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UploadCompleteLinks && other.file == file && other.self == self;

  @override
  int get hashCode => file.hashCode + self.hashCode;

  factory UploadCompleteLinks.fromJson(Map<String, dynamic> json) =>
      _$UploadCompleteLinksFromJson(json);

  Map<String, dynamic> toJson() => _$UploadCompleteLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
