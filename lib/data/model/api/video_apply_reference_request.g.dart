// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_apply_reference_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoApplyReferenceRequestCWProxy {
  VideoApplyReferenceRequest id(String id);

  VideoApplyReferenceRequest provider(VideoProviderRequest provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoApplyReferenceRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoApplyReferenceRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoApplyReferenceRequest call({String id, VideoProviderRequest provider});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoApplyReferenceRequest.copyWith(...)` or call `instanceOfVideoApplyReferenceRequest.copyWith.fieldName(value)` for a single field.
class _$VideoApplyReferenceRequestCWProxyImpl
    implements _$VideoApplyReferenceRequestCWProxy {
  const _$VideoApplyReferenceRequestCWProxyImpl(this._value);

  final VideoApplyReferenceRequest _value;

  @override
  VideoApplyReferenceRequest id(String id) => call(id: id);

  @override
  VideoApplyReferenceRequest provider(VideoProviderRequest provider) =>
      call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoApplyReferenceRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoApplyReferenceRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoApplyReferenceRequest call({
    Object? id = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return VideoApplyReferenceRequest(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as VideoProviderRequest,
    );
  }
}

extension $VideoApplyReferenceRequestCopyWith on VideoApplyReferenceRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoApplyReferenceRequest.copyWith(...)` or `instanceOfVideoApplyReferenceRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoApplyReferenceRequestCWProxy get copyWith =>
      _$VideoApplyReferenceRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoApplyReferenceRequest _$VideoApplyReferenceRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoApplyReferenceRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'provider']);
  final val = VideoApplyReferenceRequest(
    id: $checkedConvert('id', (v) => v as String),
    provider: $checkedConvert(
      'provider',
      (v) => $enumDecode(
        _$VideoProviderRequestEnumMap,
        v,
        unknownValue: VideoProviderRequest.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$VideoApplyReferenceRequestToJson(
  VideoApplyReferenceRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'provider': _$VideoProviderRequestEnumMap[instance.provider]!,
};

const _$VideoProviderRequestEnumMap = {
  VideoProviderRequest.omdb: 'omdb',
  VideoProviderRequest.tmdb: 'tmdb',
  VideoProviderRequest.unknownDefaultOpenApi: 'unknown_default_open_api',
};
