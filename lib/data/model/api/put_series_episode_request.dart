//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'put_series_episode_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PutSeriesEpisodeRequest {
  /// Returns a new [PutSeriesEpisodeRequest] instance.
  PutSeriesEpisodeRequest({
    this.airDate,

    required this.name,

    this.plot,

    required this.videoId,
  });

  @JsonKey(name: r'air_date', required: false, includeIfNull: false)
  final DateTime? airDate;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'plot', required: false, includeIfNull: false)
  final String? plot;

  @JsonKey(name: r'video_id', required: true, includeIfNull: false)
  final int videoId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PutSeriesEpisodeRequest &&
          other.airDate == airDate &&
          other.name == name &&
          other.plot == plot &&
          other.videoId == videoId;

  @override
  int get hashCode =>
      (airDate == null ? 0 : airDate.hashCode) +
      name.hashCode +
      (plot == null ? 0 : plot.hashCode) +
      videoId.hashCode;

  factory PutSeriesEpisodeRequest.fromJson(Map<String, dynamic> json) =>
      _$PutSeriesEpisodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PutSeriesEpisodeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
