//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_provider_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'apply_reference_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApplyReferenceRequest {
  /// Returns a new [ApplyReferenceRequest] instance.
  ApplyReferenceRequest({required this.id, required this.provider});

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final String id;

  @JsonKey(
    name: r'provider',
    required: true,
    includeIfNull: false,
    unknownEnumValue: MusicProviderRequest.unknownDefaultOpenApi,
  )
  final MusicProviderRequest provider;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplyReferenceRequest &&
          other.id == id &&
          other.provider == provider;

  @override
  int get hashCode => id.hashCode + provider.hashCode;

  factory ApplyReferenceRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyReferenceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ApplyReferenceRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
