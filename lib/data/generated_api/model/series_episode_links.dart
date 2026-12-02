//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'series_episode_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SeriesEpisodeLinks {
  /// Returns a new [SeriesEpisodeLinks] instance.
  SeriesEpisodeLinks({
    required this.season,

    required this.self,

    required this.series,
  });

  @JsonKey(name: r'season', required: true, includeIfNull: false)
  final Link season;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @JsonKey(name: r'series', required: true, includeIfNull: false)
  final Link series;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeriesEpisodeLinks &&
          other.season == season &&
          other.self == self &&
          other.series == series;

  @override
  int get hashCode => season.hashCode + self.hashCode + series.hashCode;

  factory SeriesEpisodeLinks.fromJson(Map<String, dynamic> json) =>
      _$SeriesEpisodeLinksFromJson(json);

  Map<String, dynamic> toJson() => _$SeriesEpisodeLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
