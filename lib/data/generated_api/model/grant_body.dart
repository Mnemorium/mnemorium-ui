//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/child_kind_wire.dart';
import 'package:ui/data/generated_api/model/grant_effect_wire.dart';
import 'package:ui/data/generated_api/model/principal_body.dart';
import 'package:ui/data/generated_api/model/resource_body.dart';
import 'package:ui/data/generated_api/model/resource_role_wire.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'grant_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GrantBody {
  /// Returns a new [GrantBody] instance.
  GrantBody({
    required this.links,

    required this.address,

    required this.childKind,

    required this.effect,

    this.grantId,

    this.principal,

    required this.role,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'address', required: true, includeIfNull: false)
  final ResourceBody address;

  @JsonKey(
    name: r'child_kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: ChildKindWire.unknownDefaultOpenApi,
  )
  final ChildKindWire childKind;

  @JsonKey(
    name: r'effect',
    required: true,
    includeIfNull: false,
    unknownEnumValue: GrantEffectWire.unknownDefaultOpenApi,
  )
  final GrantEffectWire effect;

  @JsonKey(name: r'grant_id', required: false, includeIfNull: false)
  final int? grantId;

  @JsonKey(name: r'principal', required: false, includeIfNull: false)
  final PrincipalBody? principal;

  @JsonKey(
    name: r'role',
    required: true,
    includeIfNull: false,
    unknownEnumValue: ResourceRoleWire.unknownDefaultOpenApi,
  )
  final ResourceRoleWire role;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GrantBody &&
          other.links == links &&
          other.address == address &&
          other.childKind == childKind &&
          other.effect == effect &&
          other.grantId == grantId &&
          other.principal == principal &&
          other.role == role;

  @override
  int get hashCode =>
      links.hashCode +
      address.hashCode +
      childKind.hashCode +
      effect.hashCode +
      (grantId == null ? 0 : grantId.hashCode) +
      (principal == null ? 0 : principal.hashCode) +
      role.hashCode;

  factory GrantBody.fromJson(Map<String, dynamic> json) =>
      _$GrantBodyFromJson(json);

  Map<String, dynamic> toJson() => _$GrantBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
