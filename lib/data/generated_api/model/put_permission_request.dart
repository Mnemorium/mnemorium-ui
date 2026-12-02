//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/visibility_wire.dart';
import 'package:ui/data/generated_api/model/grant_payload.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'put_permission_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PutPermissionRequest {
  /// Returns a new [PutPermissionRequest] instance.
  PutPermissionRequest({required this.grants, required this.visibility});

  @JsonKey(name: r'grants', required: true, includeIfNull: false)
  final List<GrantPayload> grants;

  @JsonKey(
    name: r'visibility',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VisibilityWire.unknownDefaultOpenApi,
  )
  final VisibilityWire visibility;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PutPermissionRequest &&
          other.grants == grants &&
          other.visibility == visibility;

  @override
  int get hashCode => grants.hashCode + visibility.hashCode;

  factory PutPermissionRequest.fromJson(Map<String, dynamic> json) =>
      _$PutPermissionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PutPermissionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
