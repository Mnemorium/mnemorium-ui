// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_album_medium_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PutAlbumMediumRequestCWProxy {
  PutAlbumMediumRequest type(MediumTypeRequest type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutAlbumMediumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutAlbumMediumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PutAlbumMediumRequest call({MediumTypeRequest type});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPutAlbumMediumRequest.copyWith(...)` or call `instanceOfPutAlbumMediumRequest.copyWith.fieldName(value)` for a single field.
class _$PutAlbumMediumRequestCWProxyImpl
    implements _$PutAlbumMediumRequestCWProxy {
  const _$PutAlbumMediumRequestCWProxyImpl(this._value);

  final PutAlbumMediumRequest _value;

  @override
  PutAlbumMediumRequest type(MediumTypeRequest type) => call(type: type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutAlbumMediumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutAlbumMediumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PutAlbumMediumRequest call({Object? type = const $CopyWithPlaceholder()}) {
    return PutAlbumMediumRequest(
      type: type == const $CopyWithPlaceholder() || type == null
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as MediumTypeRequest,
    );
  }
}

extension $PutAlbumMediumRequestCopyWith on PutAlbumMediumRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPutAlbumMediumRequest.copyWith(...)` or `instanceOfPutAlbumMediumRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PutAlbumMediumRequestCWProxy get copyWith =>
      _$PutAlbumMediumRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutAlbumMediumRequest _$PutAlbumMediumRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PutAlbumMediumRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['type']);
  final val = PutAlbumMediumRequest(
    type: $checkedConvert(
      'type',
      (v) => $enumDecode(
        _$MediumTypeRequestEnumMap,
        v,
        unknownValue: MediumTypeRequest.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$PutAlbumMediumRequestToJson(
  PutAlbumMediumRequest instance,
) => <String, dynamic>{'type': _$MediumTypeRequestEnumMap[instance.type]!};

const _$MediumTypeRequestEnumMap = {
  MediumTypeRequest.CD: 'CD',
  MediumTypeRequest.DIGITAL: 'DIGITAL',
  MediumTypeRequest.unknownDefaultOpenApi: 'unknown_default_open_api',
};
