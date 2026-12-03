// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_series_season_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchSeriesSeasonRequestCWProxy {
  PatchSeriesSeasonRequest coverImageId(int? coverImageId);

  PatchSeriesSeasonRequest name(String? name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchSeriesSeasonRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchSeriesSeasonRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchSeriesSeasonRequest call({int? coverImageId, String? name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchSeriesSeasonRequest.copyWith(...)` or call `instanceOfPatchSeriesSeasonRequest.copyWith.fieldName(value)` for a single field.
class _$PatchSeriesSeasonRequestCWProxyImpl
    implements _$PatchSeriesSeasonRequestCWProxy {
  const _$PatchSeriesSeasonRequestCWProxyImpl(this._value);

  final PatchSeriesSeasonRequest _value;

  @override
  PatchSeriesSeasonRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PatchSeriesSeasonRequest name(String? name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchSeriesSeasonRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchSeriesSeasonRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchSeriesSeasonRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PatchSeriesSeasonRequest(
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

extension $PatchSeriesSeasonRequestCopyWith on PatchSeriesSeasonRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchSeriesSeasonRequest.copyWith(...)` or `instanceOfPatchSeriesSeasonRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchSeriesSeasonRequestCWProxy get copyWith =>
      _$PatchSeriesSeasonRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchSeriesSeasonRequest _$PatchSeriesSeasonRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PatchSeriesSeasonRequest', json, ($checkedConvert) {
  final val = PatchSeriesSeasonRequest(
    coverImageId: $checkedConvert(
      'cover_image_id',
      (v) => (v as num?)?.toInt(),
    ),
    name: $checkedConvert('name', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'coverImageId': 'cover_image_id'});

Map<String, dynamic> _$PatchSeriesSeasonRequestToJson(
  PatchSeriesSeasonRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'name': ?instance.name,
};
