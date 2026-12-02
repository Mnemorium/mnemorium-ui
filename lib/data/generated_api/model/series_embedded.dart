//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/series_summary_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'series_embedded.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SeriesEmbedded {
  /// Returns a new [SeriesEmbedded] instance.
  SeriesEmbedded({required this.items});

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<SeriesSummaryResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is SeriesEmbedded && other.items == items;

  @override
  int get hashCode => items.hashCode;

  factory SeriesEmbedded.fromJson(Map<String, dynamic> json) =>
      _$SeriesEmbeddedFromJson(json);

  Map<String, dynamic> toJson() => _$SeriesEmbeddedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
