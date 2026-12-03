// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_permission_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PutPermissionRequestCWProxy {
  PutPermissionRequest grants(List<GrantPayload> grants);

  PutPermissionRequest visibility(VisibilityWire visibility);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutPermissionRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutPermissionRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PutPermissionRequest call({
    List<GrantPayload> grants,
    VisibilityWire visibility,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPutPermissionRequest.copyWith(...)` or call `instanceOfPutPermissionRequest.copyWith.fieldName(value)` for a single field.
class _$PutPermissionRequestCWProxyImpl
    implements _$PutPermissionRequestCWProxy {
  const _$PutPermissionRequestCWProxyImpl(this._value);

  final PutPermissionRequest _value;

  @override
  PutPermissionRequest grants(List<GrantPayload> grants) =>
      call(grants: grants);

  @override
  PutPermissionRequest visibility(VisibilityWire visibility) =>
      call(visibility: visibility);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutPermissionRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutPermissionRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PutPermissionRequest call({
    Object? grants = const $CopyWithPlaceholder(),
    Object? visibility = const $CopyWithPlaceholder(),
  }) {
    return PutPermissionRequest(
      grants: grants == const $CopyWithPlaceholder() || grants == null
          ? _value.grants
          // ignore: cast_nullable_to_non_nullable
          : grants as List<GrantPayload>,
      visibility:
          visibility == const $CopyWithPlaceholder() || visibility == null
          ? _value.visibility
          // ignore: cast_nullable_to_non_nullable
          : visibility as VisibilityWire,
    );
  }
}

extension $PutPermissionRequestCopyWith on PutPermissionRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPutPermissionRequest.copyWith(...)` or `instanceOfPutPermissionRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PutPermissionRequestCWProxy get copyWith =>
      _$PutPermissionRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutPermissionRequest _$PutPermissionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PutPermissionRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['grants', 'visibility']);
  final val = PutPermissionRequest(
    grants: $checkedConvert(
      'grants',
      (v) => (v as List<dynamic>)
          .map((e) => GrantPayload.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    visibility: $checkedConvert(
      'visibility',
      (v) => $enumDecode(
        _$VisibilityWireEnumMap,
        v,
        unknownValue: VisibilityWire.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$PutPermissionRequestToJson(
  PutPermissionRequest instance,
) => <String, dynamic>{
  'grants': instance.grants.map((e) => e.toJson()).toList(),
  'visibility': _$VisibilityWireEnumMap[instance.visibility]!,
};

const _$VisibilityWireEnumMap = {
  VisibilityWire.PRIVATE: 'PRIVATE',
  VisibilityWire.PUBLIC: 'PUBLIC',
  VisibilityWire.RESTRICTED: 'RESTRICTED',
  VisibilityWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
