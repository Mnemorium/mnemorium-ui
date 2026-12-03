// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_series_episode_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchSeriesEpisodeRequestCWProxy {
  PatchSeriesEpisodeRequest airDate(DateTime? airDate);

  PatchSeriesEpisodeRequest name(String? name);

  PatchSeriesEpisodeRequest plot(String? plot);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchSeriesEpisodeRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchSeriesEpisodeRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchSeriesEpisodeRequest call({
    DateTime? airDate,
    String? name,
    String? plot,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchSeriesEpisodeRequest.copyWith(...)` or call `instanceOfPatchSeriesEpisodeRequest.copyWith.fieldName(value)` for a single field.
class _$PatchSeriesEpisodeRequestCWProxyImpl
    implements _$PatchSeriesEpisodeRequestCWProxy {
  const _$PatchSeriesEpisodeRequestCWProxyImpl(this._value);

  final PatchSeriesEpisodeRequest _value;

  @override
  PatchSeriesEpisodeRequest airDate(DateTime? airDate) =>
      call(airDate: airDate);

  @override
  PatchSeriesEpisodeRequest name(String? name) => call(name: name);

  @override
  PatchSeriesEpisodeRequest plot(String? plot) => call(plot: plot);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchSeriesEpisodeRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchSeriesEpisodeRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchSeriesEpisodeRequest call({
    Object? airDate = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
  }) {
    return PatchSeriesEpisodeRequest(
      airDate: airDate == const $CopyWithPlaceholder()
          ? _value.airDate
          // ignore: cast_nullable_to_non_nullable
          : airDate as DateTime?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      plot: plot == const $CopyWithPlaceholder()
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String?,
    );
  }
}

extension $PatchSeriesEpisodeRequestCopyWith on PatchSeriesEpisodeRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchSeriesEpisodeRequest.copyWith(...)` or `instanceOfPatchSeriesEpisodeRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchSeriesEpisodeRequestCWProxy get copyWith =>
      _$PatchSeriesEpisodeRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchSeriesEpisodeRequest _$PatchSeriesEpisodeRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PatchSeriesEpisodeRequest', json, ($checkedConvert) {
  final val = PatchSeriesEpisodeRequest(
    airDate: $checkedConvert(
      'air_date',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    name: $checkedConvert('name', (v) => v as String?),
    plot: $checkedConvert('plot', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'airDate': 'air_date'});

Map<String, dynamic> _$PatchSeriesEpisodeRequestToJson(
  PatchSeriesEpisodeRequest instance,
) => <String, dynamic>{
  'air_date': ?instance.airDate?.toIso8601String(),
  'name': ?instance.name,
  'plot': ?instance.plot,
};
