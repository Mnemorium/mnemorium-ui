//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/role.dart';
import 'package:ui/data/generated_api/model/principal_kind_response_wire.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'principal_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PrincipalBody {
  /// Returns a new [PrincipalBody] instance.
  PrincipalBody({this.id, required this.kind, this.role});

  @JsonKey(name: r'id', required: false, includeIfNull: false)
  final int? id;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: PrincipalKindResponseWire.unknownDefaultOpenApi,
  )
  final PrincipalKindResponseWire kind;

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
      other is PrincipalBody &&
          other.id == id &&
          other.kind == kind &&
          other.role == role;

  @override
  int get hashCode =>
      (id == null ? 0 : id.hashCode) +
      kind.hashCode +
      (role == null ? 0 : role.hashCode);

  factory PrincipalBody.fromJson(Map<String, dynamic> json) =>
      _$PrincipalBodyFromJson(json);

  Map<String, dynamic> toJson() => _$PrincipalBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
