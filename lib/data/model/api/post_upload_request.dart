//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_upload_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostUploadRequest {
  /// Returns a new [PostUploadRequest] instance.
  PostUploadRequest({
    required this.contentType,

    required this.fileName,

    required this.fileSize,

    required this.integrityHash,
  });

  @JsonKey(name: r'content_type', required: true, includeIfNull: false)
  final String contentType;

  @JsonKey(name: r'file_name', required: true, includeIfNull: false)
  final String fileName;

  // minimum: 1
  @JsonKey(name: r'file_size', required: true, includeIfNull: false)
  final int fileSize;

  @JsonKey(name: r'integrity_hash', required: true, includeIfNull: false)
  final String integrityHash;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostUploadRequest &&
          other.contentType == contentType &&
          other.fileName == fileName &&
          other.fileSize == fileSize &&
          other.integrityHash == integrityHash;

  @override
  int get hashCode =>
      contentType.hashCode +
      fileName.hashCode +
      fileSize.hashCode +
      integrityHash.hashCode;

  factory PostUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$PostUploadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostUploadRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
