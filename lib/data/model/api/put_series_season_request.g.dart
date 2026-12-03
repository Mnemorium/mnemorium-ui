// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_series_season_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PutSeriesSeasonRequestCWProxy {
  PutSeriesSeasonRequest coverImageId(int? coverImageId);

  PutSeriesSeasonRequest name(String? name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutSeriesSeasonRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutSeriesSeasonRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PutSeriesSeasonRequest call({int? coverImageId, String? name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPutSeriesSeasonRequest.copyWith(...)` or call `instanceOfPutSeriesSeasonRequest.copyWith.fieldName(value)` for a single field.
class _$PutSeriesSeasonRequestCWProxyImpl
    implements _$PutSeriesSeasonRequestCWProxy {
  const _$PutSeriesSeasonRequestCWProxyImpl(this._value);

  final PutSeriesSeasonRequest _value;

  @override
  PutSeriesSeasonRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PutSeriesSeasonRequest name(String? name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutSeriesSeasonRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutSeriesSeasonRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PutSeriesSeasonRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PutSeriesSeasonRequest(
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
    );
  }
}

extension $PutSeriesSeasonRequestCopyWith on PutSeriesSeasonRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPutSeriesSeasonRequest.copyWith(...)` or `instanceOfPutSeriesSeasonRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PutSeriesSeasonRequestCWProxy get copyWith =>
      _$PutSeriesSeasonRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutSeriesSeasonRequest _$PutSeriesSeasonRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PutSeriesSeasonRequest', json, ($checkedConvert) {
  final val = PutSeriesSeasonRequest(
    coverImageId: $checkedConvert(
      'cover_image_id',
      (v) => (v as num?)?.toInt(),
    ),
    name: $checkedConvert('name', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'coverImageId': 'cover_image_id'});

Map<String, dynamic> _$PutSeriesSeasonRequestToJson(
  PutSeriesSeasonRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'name': ?instance.name,
};
