//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/medium_type_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'put_album_medium_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PutAlbumMediumRequest {
  /// Returns a new [PutAlbumMediumRequest] instance.
  PutAlbumMediumRequest({required this.type});

  @JsonKey(
    name: r'type',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MediumTypeRequest.unknownDefaultOpenApi,
  )
  final MediumTypeRequest type;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PutAlbumMediumRequest && other.type == type;

  @override
  int get hashCode => type.hashCode;

  factory PutAlbumMediumRequest.fromJson(Map<String, dynamic> json) =>
      _$PutAlbumMediumRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PutAlbumMediumRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
