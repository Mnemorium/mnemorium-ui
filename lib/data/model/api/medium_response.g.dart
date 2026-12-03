// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medium_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MediumResponseCWProxy {
  MediumResponse links(MediumLinks links);

  MediumResponse index(int index);

  MediumResponse trackCount(int trackCount);

  MediumResponse type(String type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MediumResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MediumResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MediumResponse call({
    MediumLinks links,
    int index,
    int trackCount,
    String type,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMediumResponse.copyWith(...)` or call `instanceOfMediumResponse.copyWith.fieldName(value)` for a single field.
class _$MediumResponseCWProxyImpl implements _$MediumResponseCWProxy {
  const _$MediumResponseCWProxyImpl(this._value);

  final MediumResponse _value;

  @override
  MediumResponse links(MediumLinks links) => call(links: links);

  @override
  MediumResponse index(int index) => call(index: index);

  @override
  MediumResponse trackCount(int trackCount) => call(trackCount: trackCount);

  @override
  MediumResponse type(String type) => call(type: type);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MediumResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MediumResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MediumResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? index = const $CopyWithPlaceholder(),
    Object? trackCount = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
  }) {
    return MediumResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as MediumLinks,
      index: index == const $CopyWithPlaceholder() || index == null
          ? _value.index
          // ignore: cast_nullable_to_non_nullable
          : index as int,
      trackCount:
          trackCount == const $CopyWithPlaceholder() || trackCount == null
          ? _value.trackCount
          // ignore: cast_nullable_to_non_nullable
          : trackCount as int,
      type: type == const $CopyWithPlaceholder() || type == null
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as String,
    );
  }
}

extension $MediumResponseCopyWith on MediumResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMediumResponse.copyWith(...)` or `instanceOfMediumResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MediumResponseCWProxy get copyWith => _$MediumResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediumResponse _$MediumResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MediumResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['_links', 'index', 'track_count', 'type'],
      );
      final val = MediumResponse(
        links: $checkedConvert(
          '_links',
          (v) => MediumLinks.fromJson(v as Map<String, dynamic>),
        ),
        index: $checkedConvert('index', (v) => (v as num).toInt()),
        trackCount: $checkedConvert('track_count', (v) => (v as num).toInt()),
        type: $checkedConvert('type', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links', 'trackCount': 'track_count'});

Map<String, dynamic> _$MediumResponseToJson(MediumResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'index': instance.index,
      'track_count': instance.trackCount,
      'type': instance.type,
    };
