//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/season_response.dart';
import 'package:ui/data/generated_api/model/series_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'series_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SeriesResponse {
  /// Returns a new [SeriesResponse] instance.
  SeriesResponse({
    required this.links,

    this.countryOfOrigin,

    this.coverImageId,

    this.firstAirDate,

    required this.genres,

    required this.id,

    required this.name,

    required this.plot,

    required this.seasons,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SeriesLinks links;

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'first_air_date', required: false, includeIfNull: false)
  final DateTime? firstAirDate;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  @JsonKey(name: r'seasons', required: true, includeIfNull: false)
  final List<SeasonResponse> seasons;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeriesResponse &&
          other.links == links &&
          other.countryOfOrigin == countryOfOrigin &&
          other.coverImageId == coverImageId &&
          other.firstAirDate == firstAirDate &&
          other.genres == genres &&
          other.id == id &&
          other.name == name &&
          other.plot == plot &&
          other.seasons == seasons;

  @override
  int get hashCode =>
      links.hashCode +
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (firstAirDate == null ? 0 : firstAirDate.hashCode) +
      genres.hashCode +
      id.hashCode +
      name.hashCode +
      plot.hashCode +
      seasons.hashCode;

  factory SeriesResponse.fromJson(Map<String, dynamic> json) =>
      _$SeriesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SeriesResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
