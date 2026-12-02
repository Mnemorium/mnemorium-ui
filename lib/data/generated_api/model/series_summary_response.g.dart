// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_summary_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesSummaryResponseCWProxy {
  SeriesSummaryResponse links(SeriesLinks links);

  SeriesSummaryResponse coverImageId(int? coverImageId);

  SeriesSummaryResponse id(int id);

  SeriesSummaryResponse name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesSummaryResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesSummaryResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesSummaryResponse call({
    SeriesLinks links,
    int? coverImageId,
    int id,
    String name,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesSummaryResponse.copyWith(...)` or call `instanceOfSeriesSummaryResponse.copyWith.fieldName(value)` for a single field.
class _$SeriesSummaryResponseCWProxyImpl
    implements _$SeriesSummaryResponseCWProxy {
  const _$SeriesSummaryResponseCWProxyImpl(this._value);

  final SeriesSummaryResponse _value;

  @override
  SeriesSummaryResponse links(SeriesLinks links) => call(links: links);

  @override
  SeriesSummaryResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  SeriesSummaryResponse id(int id) => call(id: id);

  @override
  SeriesSummaryResponse name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesSummaryResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesSummaryResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesSummaryResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return SeriesSummaryResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SeriesLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $SeriesSummaryResponseCopyWith on SeriesSummaryResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesSummaryResponse.copyWith(...)` or `instanceOfSeriesSummaryResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesSummaryResponseCWProxy get copyWith =>
      _$SeriesSummaryResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesSummaryResponse _$SeriesSummaryResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SeriesSummaryResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'id', 'name']);
  final val = SeriesSummaryResponse(
    links: $checkedConvert(
      '_links',
      (v) => SeriesLinks.fromJson(v as Map<String, dynamic>),
    ),
    coverImageId: $checkedConvert(
      'cover_image_id',
      (v) => (v as num?)?.toInt(),
    ),
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'links': '_links', 'coverImageId': 'cover_image_id'});

Map<String, dynamic> _$SeriesSummaryResponseToJson(
  SeriesSummaryResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'cover_image_id': ?instance.coverImageId,
  'id': instance.id,
  'name': instance.name,
};
