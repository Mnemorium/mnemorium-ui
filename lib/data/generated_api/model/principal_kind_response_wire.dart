//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a principal kind a representation reports (`REQ-API-018`).  `ROOT` is response-only: the root holds no stored grant, so a request never names it.
enum PrincipalKindResponseWire {
  @JsonValue(r'ROLE')
  ROLE(r'ROLE'),
  @JsonValue(r'ROOT')
  ROOT(r'ROOT'),
  @JsonValue(r'USER')
  USER(r'USER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const PrincipalKindResponseWire(this.value);

  final String value;

  @override
  String toString() => value;
}
