//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:ui/data/generated_api/model/track_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'track_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TrackListResponse {
  /// Returns a new [TrackListResponse] instance.
  TrackListResponse({required this.links, required this.items});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<TrackResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrackListResponse &&
          other.links == links &&
          other.items == items;

  @override
  int get hashCode => links.hashCode + items.hashCode;

  factory TrackListResponse.fromJson(Map<String, dynamic> json) =>
      _$TrackListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TrackListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
