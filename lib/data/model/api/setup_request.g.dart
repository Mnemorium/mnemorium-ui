// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SetupRequestCWProxy {
  SetupRequest email(String? email);

  SetupRequest password(String password);

  SetupRequest token(String token);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetupRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetupRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  SetupRequest call({String? email, String password, String token});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSetupRequest.copyWith(...)` or call `instanceOfSetupRequest.copyWith.fieldName(value)` for a single field.
class _$SetupRequestCWProxyImpl implements _$SetupRequestCWProxy {
  const _$SetupRequestCWProxyImpl(this._value);

  final SetupRequest _value;

  @override
  SetupRequest email(String? email) => call(email: email);

  @override
  SetupRequest password(String password) => call(password: password);

  @override
  SetupRequest token(String token) => call(token: token);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetupRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetupRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SetupRequest call({
    Object? email = const $CopyWithPlaceholder(),
    Object? password = const $CopyWithPlaceholder(),
    Object? token = const $CopyWithPlaceholder(),
  }) {
    return SetupRequest(
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      password: password == const $CopyWithPlaceholder() || password == null
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String,
      token: token == const $CopyWithPlaceholder() || token == null
          ? _value.token
          // ignore: cast_nullable_to_non_nullable
          : token as String,
    );
  }
}

extension $SetupRequestCopyWith on SetupRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSetupRequest.copyWith(...)` or `instanceOfSetupRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SetupRequestCWProxy get copyWith => _$SetupRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetupRequest _$SetupRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SetupRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['password', 'token']);
      final val = SetupRequest(
        email: $checkedConvert('email', (v) => v as String?),
        password: $checkedConvert('password', (v) => v as String),
        token: $checkedConvert('token', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SetupRequestToJson(SetupRequest instance) =>
    <String, dynamic>{
      'email': ?instance.email,
      'password': instance.password,
      'token': instance.token,
    };
