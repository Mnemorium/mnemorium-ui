//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/series_season_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'season_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SeasonResponse {
  /// Returns a new [SeasonResponse] instance.
  SeasonResponse({
    required this.links,

    this.coverImageId,

    required this.episodeCount,

    required this.index,

    this.name,

    required this.seriesId,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SeriesSeasonLinks links;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  // minimum: 0
  @JsonKey(name: r'episode_count', required: true, includeIfNull: false)
  final int episodeCount;

  // minimum: 0
  @JsonKey(name: r'index', required: true, includeIfNull: false)
  final int index;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @JsonKey(name: r'series_id', required: true, includeIfNull: false)
  final int seriesId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeasonResponse &&
          other.links == links &&
          other.coverImageId == coverImageId &&
          other.episodeCount == episodeCount &&
          other.index == index &&
          other.name == name &&
          other.seriesId == seriesId;

  @override
  int get hashCode =>
      links.hashCode +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      episodeCount.hashCode +
      index.hashCode +
      (name == null ? 0 : name.hashCode) +
      seriesId.hashCode;

  factory SeasonResponse.fromJson(Map<String, dynamic> json) =>
      _$SeasonResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SeasonResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
