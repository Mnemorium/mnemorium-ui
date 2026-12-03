// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_user_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchUserRequestCWProxy {
  PatchUserRequest email(String? email);

  PatchUserRequest role(Role? role);

  PatchUserRequest username(String? username);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchUserRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchUserRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchUserRequest call({String? email, Role? role, String? username});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchUserRequest.copyWith(...)` or call `instanceOfPatchUserRequest.copyWith.fieldName(value)` for a single field.
class _$PatchUserRequestCWProxyImpl implements _$PatchUserRequestCWProxy {
  const _$PatchUserRequestCWProxyImpl(this._value);

  final PatchUserRequest _value;

  @override
  PatchUserRequest email(String? email) => call(email: email);

  @override
  PatchUserRequest role(Role? role) => call(role: role);

  @override
  PatchUserRequest username(String? username) => call(username: username);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchUserRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchUserRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchUserRequest call({
    Object? email = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? username = const $CopyWithPlaceholder(),
  }) {
    return PatchUserRequest(
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      role: role == const $CopyWithPlaceholder()
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as Role?,
      username: username == const $CopyWithPlaceholder()
          ? _value.username
          // ignore: cast_nullable_to_non_nullable
          : username as String?,
    );
  }
}

extension $PatchUserRequestCopyWith on PatchUserRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchUserRequest.copyWith(...)` or `instanceOfPatchUserRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchUserRequestCWProxy get copyWith => _$PatchUserRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchUserRequest _$PatchUserRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PatchUserRequest', json, ($checkedConvert) {
      final val = PatchUserRequest(
        email: $checkedConvert('email', (v) => v as String?),
        role: $checkedConvert(
          'role',
          (v) => $enumDecodeNullable(
            _$RoleEnumMap,
            v,
            unknownValue: Role.unknownDefaultOpenApi,
          ),
        ),
        username: $checkedConvert('username', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$PatchUserRequestToJson(PatchUserRequest instance) =>
    <String, dynamic>{
      'email': ?instance.email,
      'role': ?_$RoleEnumMap[instance.role],
      'username': ?instance.username,
    };

const _$RoleEnumMap = {
  Role.ADMIN: 'ADMIN',
  Role.STANDARD: 'STANDARD',
  Role.unknownDefaultOpenApi: 'unknown_default_open_api',
};
