//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'upload_session_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UploadSessionLinks {
  /// Returns a new [UploadSessionLinks] instance.
  UploadSessionLinks({
    required this.chunk,

    required this.complete,

    required this.self,
  });

  @JsonKey(name: r'chunk', required: true, includeIfNull: false)
  final Link chunk;

  @JsonKey(name: r'complete', required: true, includeIfNull: false)
  final Link complete;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UploadSessionLinks &&
          other.chunk == chunk &&
          other.complete == complete &&
          other.self == self;

  @override
  int get hashCode => chunk.hashCode + complete.hashCode + self.hashCode;

  factory UploadSessionLinks.fromJson(Map<String, dynamic> json) =>
      _$UploadSessionLinksFromJson(json);

  Map<String, dynamic> toJson() => _$UploadSessionLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
