//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/scan_type.dart';
import 'package:ui/data/generated_api/model/asset_video_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'asset_video_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AssetVideoResponse {
  /// Returns a new [AssetVideoResponse] instance.
  AssetVideoResponse({
    required this.links,

    required this.codec,

    required this.colorId,

    required this.durationMs,

    required this.fileId,

    required this.frameCount,

    required this.height,

    required this.id,

    required this.scanType,

    required this.width,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final AssetVideoLinks links;

  @JsonKey(name: r'codec', required: true, includeIfNull: false)
  final String codec;

  @JsonKey(name: r'color_id', required: true, includeIfNull: false)
  final String colorId;

  @JsonKey(name: r'duration_ms', required: true, includeIfNull: false)
  final double durationMs;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  @JsonKey(name: r'frame_count', required: true, includeIfNull: false)
  final int frameCount;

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
      other is AssetVideoResponse &&
          other.links == links &&
          other.codec == codec &&
          other.colorId == colorId &&
          other.durationMs == durationMs &&
          other.fileId == fileId &&
          other.frameCount == frameCount &&
          other.height == height &&
          other.id == id &&
          other.scanType == scanType &&
          other.width == width;

  @override
  int get hashCode =>
      links.hashCode +
      codec.hashCode +
      colorId.hashCode +
      durationMs.hashCode +
      fileId.hashCode +
      frameCount.hashCode +
      height.hashCode +
      id.hashCode +
      scanType.hashCode +
      width.hashCode;

  factory AssetVideoResponse.fromJson(Map<String, dynamic> json) =>
      _$AssetVideoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AssetVideoResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
