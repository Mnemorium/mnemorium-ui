//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/asset_audio_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'asset_audio_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AssetAudioResponse {
  /// Returns a new [AssetAudioResponse] instance.
  AssetAudioResponse({
    required this.links,

    this.bitDepth,

    this.blockSize,

    required this.codec,

    this.durationMs,

    required this.fileId,

    required this.id,

    required this.name,

    this.sampleRateHz,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final AssetAudioLinks links;

  @JsonKey(name: r'bit_depth', required: false, includeIfNull: false)
  final int? bitDepth;

  @JsonKey(name: r'block_size', required: false, includeIfNull: false)
  final int? blockSize;

  @JsonKey(name: r'codec', required: true, includeIfNull: false)
  final String codec;

  @JsonKey(name: r'duration_ms', required: false, includeIfNull: false)
  final double? durationMs;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'sample_rate_hz', required: false, includeIfNull: false)
  final double? sampleRateHz;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssetAudioResponse &&
          other.links == links &&
          other.bitDepth == bitDepth &&
          other.blockSize == blockSize &&
          other.codec == codec &&
          other.durationMs == durationMs &&
          other.fileId == fileId &&
          other.id == id &&
          other.name == name &&
          other.sampleRateHz == sampleRateHz;

  @override
  int get hashCode =>
      links.hashCode +
      (bitDepth == null ? 0 : bitDepth.hashCode) +
      (blockSize == null ? 0 : blockSize.hashCode) +
      codec.hashCode +
      (durationMs == null ? 0 : durationMs.hashCode) +
      fileId.hashCode +
      id.hashCode +
      name.hashCode +
      (sampleRateHz == null ? 0 : sampleRateHz.hashCode);

  factory AssetAudioResponse.fromJson(Map<String, dynamic> json) =>
      _$AssetAudioResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AssetAudioResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
