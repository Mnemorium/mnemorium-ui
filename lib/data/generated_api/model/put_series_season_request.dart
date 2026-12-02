//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'put_series_season_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PutSeriesSeasonRequest {
  /// Returns a new [PutSeriesSeasonRequest] instance.
  PutSeriesSeasonRequest({this.coverImageId, this.name});

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PutSeriesSeasonRequest &&
          other.coverImageId == coverImageId &&
          other.name == name;

  @override
  int get hashCode =>
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (name == null ? 0 : name.hashCode);

  factory PutSeriesSeasonRequest.fromJson(Map<String, dynamic> json) =>
      _$PutSeriesSeasonRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PutSeriesSeasonRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
