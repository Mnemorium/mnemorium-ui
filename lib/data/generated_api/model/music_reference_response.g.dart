// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_reference_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicReferenceResponseCWProxy {
  MusicReferenceResponse id(String id);

  MusicReferenceResponse provider(String provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicReferenceResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicReferenceResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicReferenceResponse call({String id, String provider});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicReferenceResponse.copyWith(...)` or call `instanceOfMusicReferenceResponse.copyWith.fieldName(value)` for a single field.
class _$MusicReferenceResponseCWProxyImpl
    implements _$MusicReferenceResponseCWProxy {
  const _$MusicReferenceResponseCWProxyImpl(this._value);

  final MusicReferenceResponse _value;

  @override
  MusicReferenceResponse id(String id) => call(id: id);

  @override
  MusicReferenceResponse provider(String provider) => call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicReferenceResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicReferenceResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicReferenceResponse call({
    Object? id = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return MusicReferenceResponse(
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

extension $MusicReferenceResponseCopyWith on MusicReferenceResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicReferenceResponse.copyWith(...)` or `instanceOfMusicReferenceResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicReferenceResponseCWProxy get copyWith =>
      _$MusicReferenceResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicReferenceResponse _$MusicReferenceResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicReferenceResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'provider']);
  final val = MusicReferenceResponse(
    id: $checkedConvert('id', (v) => v as String),
    provider: $checkedConvert('provider', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MusicReferenceResponseToJson(
  MusicReferenceResponse instance,
) => <String, dynamic>{'id': instance.id, 'provider': instance.provider};
