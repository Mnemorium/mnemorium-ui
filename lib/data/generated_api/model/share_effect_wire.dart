//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of the effect a share requests (`REQ-API-018`).  `DENY` is absent because a share SHALL NOT grant a Deny.
enum ShareEffectWire {
  @JsonValue(r'ALLOW')
  ALLOW(r'ALLOW'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ShareEffectWire(this.value);

  final String value;

  @override
  String toString() => value;
}
