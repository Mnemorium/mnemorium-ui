//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_reference_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicReferenceResponse {
  /// Returns a new [MusicReferenceResponse] instance.
  MusicReferenceResponse({required this.id, required this.provider});

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final String id;

  @JsonKey(name: r'provider', required: true, includeIfNull: false)
  final String provider;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicReferenceResponse &&
          other.id == id &&
          other.provider == provider;

  @override
  int get hashCode => id.hashCode + provider.hashCode;

  factory MusicReferenceResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicReferenceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicReferenceResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
