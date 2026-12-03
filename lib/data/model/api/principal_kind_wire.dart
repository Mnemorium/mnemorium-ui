//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a principal kind a grant may name (`REQ-API-018`).
enum PrincipalKindWire {
  @JsonValue(r'ROLE')
  ROLE(r'ROLE'),
  @JsonValue(r'USER')
  USER(r'USER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const PrincipalKindWire(this.value);

  final String value;

  @override
  String toString() => value;
}
