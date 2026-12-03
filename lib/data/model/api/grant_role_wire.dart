//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a role a caller may store as a grant (`REQ-API-018`).  `OWNER` is absent because ownership is implicit and is never a user grant.
enum GrantRoleWire {
  @JsonValue(r'CONTRIBUTOR')
  CONTRIBUTOR(r'CONTRIBUTOR'),
  @JsonValue(r'DOWNLOADER')
  DOWNLOADER(r'DOWNLOADER'),
  @JsonValue(r'EDITOR')
  EDITOR(r'EDITOR'),
  @JsonValue(r'MANAGER')
  MANAGER(r'MANAGER'),
  @JsonValue(r'VIEWER')
  VIEWER(r'VIEWER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const GrantRoleWire(this.value);

  final String value;

  @override
  String toString() => value;
}
