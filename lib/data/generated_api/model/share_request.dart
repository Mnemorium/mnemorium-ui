//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/principal_payload.dart';
import 'package:ui/data/generated_api/model/share_role_wire.dart';
import 'package:ui/data/generated_api/model/share_effect_wire.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'share_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ShareRequest {
  /// Returns a new [ShareRequest] instance.
  ShareRequest({this.effect, required this.principal, required this.role});

  @JsonKey(
    name: r'effect',
    required: false,
    includeIfNull: false,
    unknownEnumValue: ShareEffectWire.unknownDefaultOpenApi,
  )
  final ShareEffectWire? effect;

  @JsonKey(name: r'principal', required: true, includeIfNull: false)
  final PrincipalPayload principal;

  @JsonKey(
    name: r'role',
    required: true,
    includeIfNull: false,
    unknownEnumValue: ShareRoleWire.unknownDefaultOpenApi,
  )
  final ShareRoleWire role;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShareRequest &&
          other.effect == effect &&
          other.principal == principal &&
          other.role == role;

  @override
  int get hashCode =>
      (effect == null ? 0 : effect.hashCode) +
      principal.hashCode +
      role.hashCode;

  factory ShareRequest.fromJson(Map<String, dynamic> json) =>
      _$ShareRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ShareRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
