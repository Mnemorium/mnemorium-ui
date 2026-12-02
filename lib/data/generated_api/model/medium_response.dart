//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/medium_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'medium_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MediumResponse {
  /// Returns a new [MediumResponse] instance.
  MediumResponse({
    required this.links,

    required this.index,

    required this.trackCount,

    required this.type,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final MediumLinks links;

  // minimum: 0
  @JsonKey(name: r'index', required: true, includeIfNull: false)
  final int index;

  // minimum: 0
  @JsonKey(name: r'track_count', required: true, includeIfNull: false)
  final int trackCount;

  @JsonKey(name: r'type', required: true, includeIfNull: false)
  final String type;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediumResponse &&
          other.links == links &&
          other.index == index &&
          other.trackCount == trackCount &&
          other.type == type;

  @override
  int get hashCode =>
      links.hashCode + index.hashCode + trackCount.hashCode + type.hashCode;

  factory MediumResponse.fromJson(Map<String, dynamic> json) =>
      _$MediumResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MediumResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
