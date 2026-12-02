// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TrackListResponseCWProxy {
  TrackListResponse links(SelfLinks links);

  TrackListResponse items(List<TrackResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TrackListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TrackListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  TrackListResponse call({SelfLinks links, List<TrackResponse> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTrackListResponse.copyWith(...)` or call `instanceOfTrackListResponse.copyWith.fieldName(value)` for a single field.
class _$TrackListResponseCWProxyImpl implements _$TrackListResponseCWProxy {
  const _$TrackListResponseCWProxyImpl(this._value);

  final TrackListResponse _value;

  @override
  TrackListResponse links(SelfLinks links) => call(links: links);

  @override
  TrackListResponse items(List<TrackResponse> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TrackListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TrackListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TrackListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return TrackListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<TrackResponse>,
    );
  }
}

extension $TrackListResponseCopyWith on TrackListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTrackListResponse.copyWith(...)` or `instanceOfTrackListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TrackListResponseCWProxy get copyWith =>
      _$TrackListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackListResponse _$TrackListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TrackListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'items']);
      final val = TrackListResponse(
        links: $checkedConvert(
          '_links',
          (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
        ),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => TrackResponse.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$TrackListResponseToJson(TrackListResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'items': instance.items.map((e) => e.toJson()).toList(),
    };
