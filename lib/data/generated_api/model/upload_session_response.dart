//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/upload_session_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'upload_session_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UploadSessionResponse {
  /// Returns a new [UploadSessionResponse] instance.
  UploadSessionResponse({
    required this.links,

    required this.bitmap,

    required this.expiresAt,

    this.fileId,

    required this.isFinished,

    required this.totalChunks,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final UploadSessionLinks links;

  @JsonKey(name: r'bitmap', required: true, includeIfNull: false)
  final String bitmap;

  @JsonKey(name: r'expires_at', required: true, includeIfNull: false)
  final DateTime expiresAt;

  @JsonKey(name: r'file_id', required: false, includeIfNull: false)
  final int? fileId;

  @JsonKey(name: r'is_finished', required: true, includeIfNull: false)
  final bool isFinished;

  // minimum: 0
  @JsonKey(name: r'total_chunks', required: true, includeIfNull: false)
  final int totalChunks;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UploadSessionResponse &&
          other.links == links &&
          other.bitmap == bitmap &&
          other.expiresAt == expiresAt &&
          other.fileId == fileId &&
          other.isFinished == isFinished &&
          other.totalChunks == totalChunks;

  @override
  int get hashCode =>
      links.hashCode +
      bitmap.hashCode +
      expiresAt.hashCode +
      (fileId == null ? 0 : fileId.hashCode) +
      isFinished.hashCode +
      totalChunks.hashCode;

  factory UploadSessionResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadSessionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UploadSessionResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
