//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a grant effect (`REQ-API-018`).
enum GrantEffectWire {
  @JsonValue(r'ALLOW')
  ALLOW(r'ALLOW'),
  @JsonValue(r'DENY')
  DENY(r'DENY'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const GrantEffectWire(this.value);

  final String value;

  @override
  String toString() => value;
}
