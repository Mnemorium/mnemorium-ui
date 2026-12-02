//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/scan_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoResponse {
  /// Returns a new [VideoResponse] instance.
  VideoResponse({
    required this.codec,

    required this.durationMs,

    required this.fileId,

    required this.height,

    required this.id,

    required this.scanType,

    required this.width,
  });

  @JsonKey(name: r'codec', required: true, includeIfNull: false)
  final String codec;

  @JsonKey(name: r'duration_ms', required: true, includeIfNull: false)
  final double durationMs;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  @JsonKey(name: r'height', required: true, includeIfNull: false)
  final int height;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(
    name: r'scan_type',
    required: true,
    includeIfNull: false,
    unknownEnumValue: ScanType.unknownDefaultOpenApi,
  )
  final ScanType scanType;

  @JsonKey(name: r'width', required: true, includeIfNull: false)
  final int width;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoResponse &&
          other.codec == codec &&
          other.durationMs == durationMs &&
          other.fileId == fileId &&
          other.height == height &&
          other.id == id &&
          other.scanType == scanType &&
          other.width == width;

  @override
  int get hashCode =>
      codec.hashCode +
      durationMs.hashCode +
      fileId.hashCode +
      height.hashCode +
      id.hashCode +
      scanType.hashCode +
      width.hashCode;

  factory VideoResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
