//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/principal_payload.dart';
import 'package:ui/data/generated_api/model/child_kind_wire.dart';
import 'package:ui/data/generated_api/model/grant_effect_wire.dart';
import 'package:ui/data/generated_api/model/grant_role_wire.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'grant_payload.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GrantPayload {
  /// Returns a new [GrantPayload] instance.
  GrantPayload({
    this.childKind,

    required this.effect,

    required this.principal,

    required this.role,
  });

  @JsonKey(
    name: r'child_kind',
    required: false,
    includeIfNull: false,
    unknownEnumValue: ChildKindWire.unknownDefaultOpenApi,
  )
  final ChildKindWire? childKind;

  @JsonKey(
    name: r'effect',
    required: true,
    includeIfNull: false,
    unknownEnumValue: GrantEffectWire.unknownDefaultOpenApi,
  )
  final GrantEffectWire effect;

  @JsonKey(name: r'principal', required: true, includeIfNull: false)
  final PrincipalPayload principal;

  @JsonKey(
    name: r'role',
    required: true,
    includeIfNull: false,
    unknownEnumValue: GrantRoleWire.unknownDefaultOpenApi,
  )
  final GrantRoleWire role;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GrantPayload &&
          other.childKind == childKind &&
          other.effect == effect &&
          other.principal == principal &&
          other.role == role;

  @override
  int get hashCode =>
      (childKind == null ? 0 : childKind.hashCode) +
      effect.hashCode +
      principal.hashCode +
      role.hashCode;

  factory GrantPayload.fromJson(Map<String, dynamic> json) =>
      _$GrantPayloadFromJson(json);

  Map<String, dynamic> toJson() => _$GrantPayloadToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
