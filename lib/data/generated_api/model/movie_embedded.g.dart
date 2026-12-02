// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_embedded.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieEmbeddedCWProxy {
  MovieEmbedded items(List<MovieSummary> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  MovieEmbedded call({List<MovieSummary> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMovieEmbedded.copyWith(...)` or call `instanceOfMovieEmbedded.copyWith.fieldName(value)` for a single field.
class _$MovieEmbeddedCWProxyImpl implements _$MovieEmbeddedCWProxy {
  const _$MovieEmbeddedCWProxyImpl(this._value);

  final MovieEmbedded _value;

  @override
  MovieEmbedded items(List<MovieSummary> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieEmbedded(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieEmbedded(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MovieEmbedded call({Object? items = const $CopyWithPlaceholder()}) {
    return MovieEmbedded(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<MovieSummary>,
    );
  }
}

extension $MovieEmbeddedCopyWith on MovieEmbedded {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMovieEmbedded.copyWith(...)` or `instanceOfMovieEmbedded.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieEmbeddedCWProxy get copyWith => _$MovieEmbeddedCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieEmbedded _$MovieEmbeddedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MovieEmbedded', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MovieEmbedded(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MovieSummary.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MovieEmbeddedToJson(MovieEmbedded instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
