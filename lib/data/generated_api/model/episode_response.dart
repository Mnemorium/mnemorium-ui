//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/series_episode_links.dart';
import 'package:ui/data/generated_api/model/video_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'episode_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EpisodeResponse {
  /// Returns a new [EpisodeResponse] instance.
  EpisodeResponse({
    required this.links,

    this.airDate,

    required this.id,

    required this.name,

    required this.plot,

    required this.seasonIndex,

    required this.seriesId,

    required this.video,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SeriesEpisodeLinks links;

  @JsonKey(name: r'air_date', required: false, includeIfNull: false)
  final DateTime? airDate;

  // minimum: 0
  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  // minimum: 0
  @JsonKey(name: r'season_index', required: true, includeIfNull: false)
  final int seasonIndex;

  @JsonKey(name: r'series_id', required: true, includeIfNull: false)
  final int seriesId;

  @JsonKey(name: r'video', required: true, includeIfNull: false)
  final VideoResponse video;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EpisodeResponse &&
          other.links == links &&
          other.airDate == airDate &&
          other.id == id &&
          other.name == name &&
          other.plot == plot &&
          other.seasonIndex == seasonIndex &&
          other.seriesId == seriesId &&
          other.video == video;

  @override
  int get hashCode =>
      links.hashCode +
      (airDate == null ? 0 : airDate.hashCode) +
      id.hashCode +
      name.hashCode +
      plot.hashCode +
      seasonIndex.hashCode +
      seriesId.hashCode +
      video.hashCode;

  factory EpisodeResponse.fromJson(Map<String, dynamic> json) =>
      _$EpisodeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EpisodeResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
