//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/role.dart';
import 'package:ui/data/generated_api/model/principal_kind_wire.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'principal_payload.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PrincipalPayload {
  /// Returns a new [PrincipalPayload] instance.
  PrincipalPayload({this.id, required this.kind, this.role});

  @JsonKey(name: r'id', required: false, includeIfNull: false)
  final int? id;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: PrincipalKindWire.unknownDefaultOpenApi,
  )
  final PrincipalKindWire kind;

  @JsonKey(
    name: r'role',
    required: false,
    includeIfNull: false,
    unknownEnumValue: Role.unknownDefaultOpenApi,
  )
  final Role? role;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrincipalPayload &&
          other.id == id &&
          other.kind == kind &&
          other.role == role;

  @override
  int get hashCode =>
      (id == null ? 0 : id.hashCode) +
      kind.hashCode +
      (role == null ? 0 : role.hashCode);

  factory PrincipalPayload.fromJson(Map<String, dynamic> json) =>
      _$PrincipalPayloadFromJson(json);

  Map<String, dynamic> toJson() => _$PrincipalPayloadToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
