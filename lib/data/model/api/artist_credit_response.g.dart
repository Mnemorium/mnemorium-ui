// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'artist_credit_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ArtistCreditResponseCWProxy {
  ArtistCreditResponse joinPhrase(String? joinPhrase);

  ArtistCreditResponse name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ArtistCreditResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ArtistCreditResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  ArtistCreditResponse call({String? joinPhrase, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfArtistCreditResponse.copyWith(...)` or call `instanceOfArtistCreditResponse.copyWith.fieldName(value)` for a single field.
class _$ArtistCreditResponseCWProxyImpl
    implements _$ArtistCreditResponseCWProxy {
  const _$ArtistCreditResponseCWProxyImpl(this._value);

  final ArtistCreditResponse _value;

  @override
  ArtistCreditResponse joinPhrase(String? joinPhrase) =>
      call(joinPhrase: joinPhrase);

  @override
  ArtistCreditResponse name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ArtistCreditResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ArtistCreditResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ArtistCreditResponse call({
    Object? joinPhrase = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return ArtistCreditResponse(
      joinPhrase: joinPhrase == const $CopyWithPlaceholder()
          ? _value.joinPhrase
          // ignore: cast_nullable_to_non_nullable
          : joinPhrase as String?,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $ArtistCreditResponseCopyWith on ArtistCreditResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfArtistCreditResponse.copyWith(...)` or `instanceOfArtistCreditResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ArtistCreditResponseCWProxy get copyWith =>
      _$ArtistCreditResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ArtistCreditResponse _$ArtistCreditResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ArtistCreditResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['name']);
  final val = ArtistCreditResponse(
    joinPhrase: $checkedConvert('join_phrase', (v) => v as String?),
    name: $checkedConvert('name', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'joinPhrase': 'join_phrase'});

Map<String, dynamic> _$ArtistCreditResponseToJson(
  ArtistCreditResponse instance,
) => <String, dynamic>{
  'join_phrase': ?instance.joinPhrase,
  'name': instance.name,
};
