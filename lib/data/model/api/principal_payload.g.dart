// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'principal_payload.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PrincipalPayloadCWProxy {
  PrincipalPayload id(int? id);

  PrincipalPayload kind(PrincipalKindWire kind);

  PrincipalPayload role(Role? role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PrincipalPayload(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PrincipalPayload(...).copyWith(id: 12, name: "My name")
  /// ```
  PrincipalPayload call({int? id, PrincipalKindWire kind, Role? role});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPrincipalPayload.copyWith(...)` or call `instanceOfPrincipalPayload.copyWith.fieldName(value)` for a single field.
class _$PrincipalPayloadCWProxyImpl implements _$PrincipalPayloadCWProxy {
  const _$PrincipalPayloadCWProxyImpl(this._value);

  final PrincipalPayload _value;

  @override
  PrincipalPayload id(int? id) => call(id: id);

  @override
  PrincipalPayload kind(PrincipalKindWire kind) => call(kind: kind);

  @override
  PrincipalPayload role(Role? role) => call(role: role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PrincipalPayload(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PrincipalPayload(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PrincipalPayload call({
    Object? id = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
  }) {
    return PrincipalPayload(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as PrincipalKindWire,
      role: role == const $CopyWithPlaceholder()
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as Role?,
    );
  }
}

extension $PrincipalPayloadCopyWith on PrincipalPayload {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPrincipalPayload.copyWith(...)` or `instanceOfPrincipalPayload.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PrincipalPayloadCWProxy get copyWith => _$PrincipalPayloadCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrincipalPayload _$PrincipalPayloadFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PrincipalPayload', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['kind']);
      final val = PrincipalPayload(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(
            _$PrincipalKindWireEnumMap,
            v,
            unknownValue: PrincipalKindWire.unknownDefaultOpenApi,
          ),
        ),
        role: $checkedConvert(
          'role',
          (v) => $enumDecodeNullable(
            _$RoleEnumMap,
            v,
            unknownValue: Role.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PrincipalPayloadToJson(PrincipalPayload instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'kind': _$PrincipalKindWireEnumMap[instance.kind]!,
      'role': ?_$RoleEnumMap[instance.role],
    };

const _$PrincipalKindWireEnumMap = {
  PrincipalKindWire.ROLE: 'ROLE',
  PrincipalKindWire.USER: 'USER',
  PrincipalKindWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$RoleEnumMap = {
  Role.ADMIN: 'ADMIN',
  Role.STANDARD: 'STANDARD',
  Role.unknownDefaultOpenApi: 'unknown_default_open_api',
};
