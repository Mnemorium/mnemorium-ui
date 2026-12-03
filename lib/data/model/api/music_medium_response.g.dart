// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_medium_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicMediumResponseCWProxy {
  MusicMediumResponse format(String format);

  MusicMediumResponse index(int index);

  MusicMediumResponse trackCount(int trackCount);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMediumResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMediumResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicMediumResponse call({String format, int index, int trackCount});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicMediumResponse.copyWith(...)` or call `instanceOfMusicMediumResponse.copyWith.fieldName(value)` for a single field.
class _$MusicMediumResponseCWProxyImpl implements _$MusicMediumResponseCWProxy {
  const _$MusicMediumResponseCWProxyImpl(this._value);

  final MusicMediumResponse _value;

  @override
  MusicMediumResponse format(String format) => call(format: format);

  @override
  MusicMediumResponse index(int index) => call(index: index);

  @override
  MusicMediumResponse trackCount(int trackCount) =>
      call(trackCount: trackCount);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMediumResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMediumResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicMediumResponse call({
    Object? format = const $CopyWithPlaceholder(),
    Object? index = const $CopyWithPlaceholder(),
    Object? trackCount = const $CopyWithPlaceholder(),
  }) {
    return MusicMediumResponse(
      format: format == const $CopyWithPlaceholder() || format == null
          ? _value.format
          // ignore: cast_nullable_to_non_nullable
          : format as String,
      index: index == const $CopyWithPlaceholder() || index == null
          ? _value.index
          // ignore: cast_nullable_to_non_nullable
          : index as int,
      trackCount:
          trackCount == const $CopyWithPlaceholder() || trackCount == null
          ? _value.trackCount
          // ignore: cast_nullable_to_non_nullable
          : trackCount as int,
    );
  }
}

extension $MusicMediumResponseCopyWith on MusicMediumResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicMediumResponse.copyWith(...)` or `instanceOfMusicMediumResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicMediumResponseCWProxy get copyWith =>
      _$MusicMediumResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicMediumResponse _$MusicMediumResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MusicMediumResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['format', 'index', 'track_count']);
      final val = MusicMediumResponse(
        format: $checkedConvert('format', (v) => v as String),
        index: $checkedConvert('index', (v) => (v as num).toInt()),
        trackCount: $checkedConvert('track_count', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'trackCount': 'track_count'});

Map<String, dynamic> _$MusicMediumResponseToJson(
  MusicMediumResponse instance,
) => <String, dynamic>{
  'format': instance.format,
  'index': instance.index,
  'track_count': instance.trackCount,
};
