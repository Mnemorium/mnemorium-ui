// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_credential_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchCredentialRequestCWProxy {
  PatchCredentialRequest password(String password);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchCredentialRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchCredentialRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchCredentialRequest call({String password});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchCredentialRequest.copyWith(...)` or call `instanceOfPatchCredentialRequest.copyWith.fieldName(value)` for a single field.
class _$PatchCredentialRequestCWProxyImpl
    implements _$PatchCredentialRequestCWProxy {
  const _$PatchCredentialRequestCWProxyImpl(this._value);

  final PatchCredentialRequest _value;

  @override
  PatchCredentialRequest password(String password) => call(password: password);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchCredentialRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchCredentialRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchCredentialRequest call({
    Object? password = const $CopyWithPlaceholder(),
  }) {
    return PatchCredentialRequest(
      password: password == const $CopyWithPlaceholder() || password == null
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String,
    );
  }
}

extension $PatchCredentialRequestCopyWith on PatchCredentialRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchCredentialRequest.copyWith(...)` or `instanceOfPatchCredentialRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchCredentialRequestCWProxy get copyWith =>
      _$PatchCredentialRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchCredentialRequest _$PatchCredentialRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PatchCredentialRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['password']);
  final val = PatchCredentialRequest(
    password: $checkedConvert('password', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$PatchCredentialRequestToJson(
  PatchCredentialRequest instance,
) => <String, dynamic>{'password': instance.password};
