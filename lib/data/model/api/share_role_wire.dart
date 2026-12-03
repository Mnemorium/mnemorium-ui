//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a read role a share grants (`REQ-API-018`).
enum ShareRoleWire {
  @JsonValue(r'DOWNLOADER')
  DOWNLOADER(r'DOWNLOADER'),
  @JsonValue(r'VIEWER')
  VIEWER(r'VIEWER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ShareRoleWire(this.value);

  final String value;

  @override
  String toString() => value;
}
