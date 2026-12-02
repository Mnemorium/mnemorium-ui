// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_embedded.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesEmbeddedCWProxy {
  SeriesEmbedded items(List<SeriesSummaryResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesEmbedded call({List<SeriesSummaryResponse> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesEmbedded.copyWith(...)` or call `instanceOfSeriesEmbedded.copyWith.fieldName(value)` for a single field.
class _$SeriesEmbeddedCWProxyImpl implements _$SeriesEmbeddedCWProxy {
  const _$SeriesEmbeddedCWProxyImpl(this._value);

  final SeriesEmbedded _value;

  @override
  SeriesEmbedded items(List<SeriesSummaryResponse> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesEmbedded call({Object? items = const $CopyWithPlaceholder()}) {
    return SeriesEmbedded(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<SeriesSummaryResponse>,
    );
  }
}

extension $SeriesEmbeddedCopyWith on SeriesEmbedded {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesEmbedded.copyWith(...)` or `instanceOfSeriesEmbedded.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesEmbeddedCWProxy get copyWith => _$SeriesEmbeddedCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesEmbedded _$SeriesEmbeddedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SeriesEmbedded', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = SeriesEmbedded(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) =>
                    SeriesSummaryResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SeriesEmbeddedToJson(SeriesEmbedded instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
