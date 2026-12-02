//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/series_list_links.dart';
import 'package:ui/data/generated_api/model/series_embedded.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'series_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SeriesListResponse {
  /// Returns a new [SeriesListResponse] instance.
  SeriesListResponse({required this.embedded, required this.links});

  @JsonKey(name: r'_embedded', required: true, includeIfNull: false)
  final SeriesEmbedded embedded;

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SeriesListLinks links;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeriesListResponse &&
          other.embedded == embedded &&
          other.links == links;

  @override
  int get hashCode => embedded.hashCode + links.hashCode;

  factory SeriesListResponse.fromJson(Map<String, dynamic> json) =>
      _$SeriesListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SeriesListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
