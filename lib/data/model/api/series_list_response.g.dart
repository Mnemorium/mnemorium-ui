// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesListResponseCWProxy {
  SeriesListResponse embedded(SeriesEmbedded embedded);

  SeriesListResponse links(SeriesListLinks links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesListResponse call({SeriesEmbedded embedded, SeriesListLinks links});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesListResponse.copyWith(...)` or call `instanceOfSeriesListResponse.copyWith.fieldName(value)` for a single field.
class _$SeriesListResponseCWProxyImpl implements _$SeriesListResponseCWProxy {
  const _$SeriesListResponseCWProxyImpl(this._value);

  final SeriesListResponse _value;

  @override
  SeriesListResponse embedded(SeriesEmbedded embedded) =>
      call(embedded: embedded);

  @override
  SeriesListResponse links(SeriesListLinks links) => call(links: links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesListResponse call({
    Object? embedded = const $CopyWithPlaceholder(),
    Object? links = const $CopyWithPlaceholder(),
  }) {
    return SeriesListResponse(
      embedded: embedded == const $CopyWithPlaceholder() || embedded == null
          ? _value.embedded
          // ignore: cast_nullable_to_non_nullable
          : embedded as SeriesEmbedded,
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SeriesListLinks,
    );
  }
}

extension $SeriesListResponseCopyWith on SeriesListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesListResponse.copyWith(...)` or `instanceOfSeriesListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesListResponseCWProxy get copyWith =>
      _$SeriesListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesListResponse _$SeriesListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SeriesListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_embedded', '_links']);
      final val = SeriesListResponse(
        embedded: $checkedConvert(
          '_embedded',
          (v) => SeriesEmbedded.fromJson(v as Map<String, dynamic>),
        ),
        links: $checkedConvert(
          '_links',
          (v) => SeriesListLinks.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'embedded': '_embedded', 'links': '_links'});

Map<String, dynamic> _$SeriesListResponseToJson(SeriesListResponse instance) =>
    <String, dynamic>{
      '_embedded': instance.embedded.toJson(),
      '_links': instance.links.toJson(),
    };
