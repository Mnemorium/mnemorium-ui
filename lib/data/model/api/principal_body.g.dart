// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'principal_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PrincipalBodyCWProxy {
  PrincipalBody id(int? id);

  PrincipalBody kind(PrincipalKindResponseWire kind);

  PrincipalBody role(Role? role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PrincipalBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PrincipalBody(...).copyWith(id: 12, name: "My name")
  /// ```
  PrincipalBody call({int? id, PrincipalKindResponseWire kind, Role? role});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPrincipalBody.copyWith(...)` or call `instanceOfPrincipalBody.copyWith.fieldName(value)` for a single field.
class _$PrincipalBodyCWProxyImpl implements _$PrincipalBodyCWProxy {
  const _$PrincipalBodyCWProxyImpl(this._value);

  final PrincipalBody _value;

  @override
  PrincipalBody id(int? id) => call(id: id);

  @override
  PrincipalBody kind(PrincipalKindResponseWire kind) => call(kind: kind);

  @override
  PrincipalBody role(Role? role) => call(role: role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PrincipalBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PrincipalBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PrincipalBody call({
    Object? id = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
  }) {
    return PrincipalBody(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as PrincipalKindResponseWire,
      role: role == const $CopyWithPlaceholder()
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as Role?,
    );
  }
}

extension $PrincipalBodyCopyWith on PrincipalBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPrincipalBody.copyWith(...)` or `instanceOfPrincipalBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PrincipalBodyCWProxy get copyWith => _$PrincipalBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrincipalBody _$PrincipalBodyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PrincipalBody', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['kind']);
      final val = PrincipalBody(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(
            _$PrincipalKindResponseWireEnumMap,
            v,
            unknownValue: PrincipalKindResponseWire.unknownDefaultOpenApi,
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

Map<String, dynamic> _$PrincipalBodyToJson(PrincipalBody instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'kind': _$PrincipalKindResponseWireEnumMap[instance.kind]!,
      'role': ?_$RoleEnumMap[instance.role],
    };

const _$PrincipalKindResponseWireEnumMap = {
  PrincipalKindResponseWire.ROLE: 'ROLE',
  PrincipalKindResponseWire.ROOT: 'ROOT',
  PrincipalKindResponseWire.USER: 'USER',
  PrincipalKindResponseWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$RoleEnumMap = {
  Role.ADMIN: 'ADMIN',
  Role.STANDARD: 'STANDARD',
  Role.unknownDefaultOpenApi: 'unknown_default_open_api',
};
