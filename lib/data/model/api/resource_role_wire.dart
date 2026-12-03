//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a resource role a permission representation reports (`REQ-API-018`).
enum ResourceRoleWire {
  @JsonValue(r'CONTRIBUTOR')
  CONTRIBUTOR(r'CONTRIBUTOR'),
  @JsonValue(r'DOWNLOADER')
  DOWNLOADER(r'DOWNLOADER'),
  @JsonValue(r'EDITOR')
  EDITOR(r'EDITOR'),
  @JsonValue(r'MANAGER')
  MANAGER(r'MANAGER'),
  @JsonValue(r'OWNER')
  OWNER(r'OWNER'),
  @JsonValue(r'VIEWER')
  VIEWER(r'VIEWER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ResourceRoleWire(this.value);

  final String value;

  @override
  String toString() => value;
}
