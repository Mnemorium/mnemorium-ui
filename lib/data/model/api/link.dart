//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'link.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Link {
  /// Returns a new [Link] instance.
  Link({required this.href, this.templated});

  @JsonKey(name: r'href', required: true, includeIfNull: false)
  final String href;

  @JsonKey(name: r'templated', required: false, includeIfNull: false)
  final bool? templated;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Link && other.href == href && other.templated == templated;

  @override
  int get hashCode =>
      href.hashCode + (templated == null ? 0 : templated.hashCode);

  factory Link.fromJson(Map<String, dynamic> json) => _$LinkFromJson(json);

  Map<String, dynamic> toJson() => _$LinkToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
