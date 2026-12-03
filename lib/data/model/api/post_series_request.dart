//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_series_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostSeriesRequest {
  /// Returns a new [PostSeriesRequest] instance.
  PostSeriesRequest({
    this.countryOfOrigin,

    this.coverImageId,

    this.firstAirDate,

    this.genres,

    required this.name,

    this.plot,
  });

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'first_air_date', required: false, includeIfNull: false)
  final DateTime? firstAirDate;

  @JsonKey(name: r'genres', required: false, includeIfNull: false)
  final List<String>? genres;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'plot', required: false, includeIfNull: false)
  final String? plot;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostSeriesRequest &&
          other.countryOfOrigin == countryOfOrigin &&
          other.coverImageId == coverImageId &&
          other.firstAirDate == firstAirDate &&
          other.genres == genres &&
          other.name == name &&
          other.plot == plot;

  @override
  int get hashCode =>
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (firstAirDate == null ? 0 : firstAirDate.hashCode) +
      (genres == null ? 0 : genres.hashCode) +
      name.hashCode +
      (plot == null ? 0 : plot.hashCode);

  factory PostSeriesRequest.fromJson(Map<String, dynamic> json) =>
      _$PostSeriesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostSeriesRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
