//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_medium_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicMediumResponse {
  /// Returns a new [MusicMediumResponse] instance.
  MusicMediumResponse({
    required this.format,

    required this.index,

    required this.trackCount,
  });

  @JsonKey(name: r'format', required: true, includeIfNull: false)
  final String format;

  // minimum: 0
  @JsonKey(name: r'index', required: true, includeIfNull: false)
  final int index;

  // minimum: 0
  @JsonKey(name: r'track_count', required: true, includeIfNull: false)
  final int trackCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicMediumResponse &&
          other.format == format &&
          other.index == index &&
          other.trackCount == trackCount;

  @override
  int get hashCode => format.hashCode + index.hashCode + trackCount.hashCode;

  factory MusicMediumResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicMediumResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicMediumResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
