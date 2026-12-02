// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ShareRequestCWProxy {
  ShareRequest effect(ShareEffectWire? effect);

  ShareRequest principal(PrincipalPayload principal);

  ShareRequest role(ShareRoleWire role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ShareRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ShareRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  ShareRequest call({
    ShareEffectWire? effect,
    PrincipalPayload principal,
    ShareRoleWire role,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfShareRequest.copyWith(...)` or call `instanceOfShareRequest.copyWith.fieldName(value)` for a single field.
class _$ShareRequestCWProxyImpl implements _$ShareRequestCWProxy {
  const _$ShareRequestCWProxyImpl(this._value);

  final ShareRequest _value;

  @override
  ShareRequest effect(ShareEffectWire? effect) => call(effect: effect);

  @override
  ShareRequest principal(PrincipalPayload principal) =>
      call(principal: principal);

  @override
  ShareRequest role(ShareRoleWire role) => call(role: role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ShareRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ShareRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ShareRequest call({
    Object? effect = const $CopyWithPlaceholder(),
    Object? principal = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
  }) {
    return ShareRequest(
      effect: effect == const $CopyWithPlaceholder()
          ? _value.effect
          // ignore: cast_nullable_to_non_nullable
          : effect as ShareEffectWire?,
      principal: principal == const $CopyWithPlaceholder() || principal == null
          ? _value.principal
          // ignore: cast_nullable_to_non_nullable
          : principal as PrincipalPayload,
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as ShareRoleWire,
    );
  }
}

extension $ShareRequestCopyWith on ShareRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfShareRequest.copyWith(...)` or `instanceOfShareRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ShareRequestCWProxy get copyWith => _$ShareRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShareRequest _$ShareRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ShareRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['principal', 'role']);
      final val = ShareRequest(
        effect: $checkedConvert(
          'effect',
          (v) => $enumDecodeNullable(
            _$ShareEffectWireEnumMap,
            v,
            unknownValue: ShareEffectWire.unknownDefaultOpenApi,
          ),
        ),
        principal: $checkedConvert(
          'principal',
          (v) => PrincipalPayload.fromJson(v as Map<String, dynamic>),
        ),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$ShareRoleWireEnumMap,
            v,
            unknownValue: ShareRoleWire.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ShareRequestToJson(ShareRequest instance) =>
    <String, dynamic>{
      'effect': ?_$ShareEffectWireEnumMap[instance.effect],
      'principal': instance.principal.toJson(),
      'role': _$ShareRoleWireEnumMap[instance.role]!,
    };

const _$ShareEffectWireEnumMap = {
  ShareEffectWire.ALLOW: 'ALLOW',
  ShareEffectWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ShareRoleWireEnumMap = {
  ShareRoleWire.DOWNLOADER: 'DOWNLOADER',
  ShareRoleWire.VIEWER: 'VIEWER',
  ShareRoleWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
