// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_reference_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApplyReferenceRequestCWProxy {
  ApplyReferenceRequest id(String id);

  ApplyReferenceRequest provider(MusicProviderRequest provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApplyReferenceRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplyReferenceRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  ApplyReferenceRequest call({String id, MusicProviderRequest provider});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfApplyReferenceRequest.copyWith(...)` or call `instanceOfApplyReferenceRequest.copyWith.fieldName(value)` for a single field.
class _$ApplyReferenceRequestCWProxyImpl
    implements _$ApplyReferenceRequestCWProxy {
  const _$ApplyReferenceRequestCWProxyImpl(this._value);

  final ApplyReferenceRequest _value;

  @override
  ApplyReferenceRequest id(String id) => call(id: id);

  @override
  ApplyReferenceRequest provider(MusicProviderRequest provider) =>
      call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApplyReferenceRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplyReferenceRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ApplyReferenceRequest call({
    Object? id = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return ApplyReferenceRequest(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as MusicProviderRequest,
    );
  }
}

extension $ApplyReferenceRequestCopyWith on ApplyReferenceRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfApplyReferenceRequest.copyWith(...)` or `instanceOfApplyReferenceRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApplyReferenceRequestCWProxy get copyWith =>
      _$ApplyReferenceRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplyReferenceRequest _$ApplyReferenceRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ApplyReferenceRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'provider']);
  final val = ApplyReferenceRequest(
    id: $checkedConvert('id', (v) => v as String),
    provider: $checkedConvert(
      'provider',
      (v) => $enumDecode(
        _$MusicProviderRequestEnumMap,
        v,
        unknownValue: MusicProviderRequest.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$ApplyReferenceRequestToJson(
  ApplyReferenceRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'provider': _$MusicProviderRequestEnumMap[instance.provider]!,
};

const _$MusicProviderRequestEnumMap = {
  MusicProviderRequest.musicbrainz: 'musicbrainz',
  MusicProviderRequest.unknownDefaultOpenApi: 'unknown_default_open_api',
};
