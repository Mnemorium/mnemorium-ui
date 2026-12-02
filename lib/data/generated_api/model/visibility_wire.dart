//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a resource visibility (`REQ-API-018`).
enum VisibilityWire {
  @JsonValue(r'PRIVATE')
  PRIVATE(r'PRIVATE'),
  @JsonValue(r'PUBLIC')
  PUBLIC(r'PUBLIC'),
  @JsonValue(r'RESTRICTED')
  RESTRICTED(r'RESTRICTED'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VisibilityWire(this.value);

  final String value;

  @override
  String toString() => value;
}
