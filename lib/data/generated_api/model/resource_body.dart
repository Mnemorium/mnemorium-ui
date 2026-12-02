//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/resource_kind_wire.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'resource_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ResourceBody {
  /// Returns a new [ResourceBody] instance.
  ResourceBody({required this.id, required this.kind});

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(
    name: r'kind',
    required: true,
    includeIfNull: false,
    unknownEnumValue: ResourceKindWire.unknownDefaultOpenApi,
  )
  final ResourceKindWire kind;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResourceBody && other.id == id && other.kind == kind;

  @override
  int get hashCode => id.hashCode + kind.hashCode;

  factory ResourceBody.fromJson(Map<String, dynamic> json) =>
      _$ResourceBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ResourceBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
