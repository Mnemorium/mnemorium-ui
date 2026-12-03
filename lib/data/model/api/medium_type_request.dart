//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// The medium types the API accepts.  A medium type is a closed vocabulary: a value outside it answers `422` and applies nothing. The handler still parses the raw wire value, so the rejection is the catalogue's `enum_validation_failed` event rather than a framework decode failure (`REQ-API-018`).
enum MediumTypeRequest {
  @JsonValue(r'CD')
  CD(r'CD'),
  @JsonValue(r'DIGITAL')
  DIGITAL(r'DIGITAL'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MediumTypeRequest(this.value);

  final String value;

  @override
  String toString() => value;
}
