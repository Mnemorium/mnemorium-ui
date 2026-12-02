//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'series_season_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SeriesSeasonLinks {
  /// Returns a new [SeriesSeasonLinks] instance.
  SeriesSeasonLinks({
    this.cover,

    required this.episodes,

    required this.self,

    required this.series,
  });

  @JsonKey(name: r'cover', required: false, includeIfNull: false)
  final Link? cover;

  @JsonKey(name: r'episodes', required: true, includeIfNull: false)
  final Link episodes;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @JsonKey(name: r'series', required: true, includeIfNull: false)
  final Link series;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeriesSeasonLinks &&
          other.cover == cover &&
          other.episodes == episodes &&
          other.self == self &&
          other.series == series;

  @override
  int get hashCode =>
      (cover == null ? 0 : cover.hashCode) +
      episodes.hashCode +
      self.hashCode +
      series.hashCode;

  factory SeriesSeasonLinks.fromJson(Map<String, dynamic> json) =>
      _$SeriesSeasonLinksFromJson(json);

  Map<String, dynamic> toJson() => _$SeriesSeasonLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
