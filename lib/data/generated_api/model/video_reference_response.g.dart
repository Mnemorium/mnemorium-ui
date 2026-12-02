// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_reference_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoReferenceResponseCWProxy {
  VideoReferenceResponse id(String id);

  VideoReferenceResponse provider(String provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoReferenceResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoReferenceResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoReferenceResponse call({String id, String provider});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoReferenceResponse.copyWith(...)` or call `instanceOfVideoReferenceResponse.copyWith.fieldName(value)` for a single field.
class _$VideoReferenceResponseCWProxyImpl
    implements _$VideoReferenceResponseCWProxy {
  const _$VideoReferenceResponseCWProxyImpl(this._value);

  final VideoReferenceResponse _value;

  @override
  VideoReferenceResponse id(String id) => call(id: id);

  @override
  VideoReferenceResponse provider(String provider) => call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoReferenceResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoReferenceResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoReferenceResponse call({
    Object? id = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return VideoReferenceResponse(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String,
    );
  }
}

extension $VideoReferenceResponseCopyWith on VideoReferenceResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoReferenceResponse.copyWith(...)` or `instanceOfVideoReferenceResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoReferenceResponseCWProxy get copyWith =>
      _$VideoReferenceResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoReferenceResponse _$VideoReferenceResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoReferenceResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'provider']);
  final val = VideoReferenceResponse(
    id: $checkedConvert('id', (v) => v as String),
    provider: $checkedConvert('provider', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$VideoReferenceResponseToJson(
  VideoReferenceResponse instance,
) => <String, dynamic>{'id': instance.id, 'provider': instance.provider};
