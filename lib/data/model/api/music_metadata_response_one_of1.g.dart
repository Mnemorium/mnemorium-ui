// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_metadata_response_one_of1.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicMetadataResponseOneOf1CWProxy {
  MusicMetadataResponseOneOf1 artistCredits(
    List<ArtistCreditResponse> artistCredits,
  );

  MusicMetadataResponseOneOf1 genres(List<String> genres);

  MusicMetadataResponseOneOf1 isrcs(List<String> isrcs);

  MusicMetadataResponseOneOf1 kind(MusicMetadataResponseOneOf1KindEnum kind);

  MusicMetadataResponseOneOf1 title(String title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicMetadataResponseOneOf1 call({
    List<ArtistCreditResponse> artistCredits,
    List<String> genres,
    List<String> isrcs,
    MusicMetadataResponseOneOf1KindEnum kind,
    String title,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicMetadataResponseOneOf1.copyWith(...)` or call `instanceOfMusicMetadataResponseOneOf1.copyWith.fieldName(value)` for a single field.
class _$MusicMetadataResponseOneOf1CWProxyImpl
    implements _$MusicMetadataResponseOneOf1CWProxy {
  const _$MusicMetadataResponseOneOf1CWProxyImpl(this._value);

  final MusicMetadataResponseOneOf1 _value;

  @override
  MusicMetadataResponseOneOf1 artistCredits(
    List<ArtistCreditResponse> artistCredits,
  ) => call(artistCredits: artistCredits);

  @override
  MusicMetadataResponseOneOf1 genres(List<String> genres) =>
      call(genres: genres);

  @override
  MusicMetadataResponseOneOf1 isrcs(List<String> isrcs) => call(isrcs: isrcs);

  @override
  MusicMetadataResponseOneOf1 kind(MusicMetadataResponseOneOf1KindEnum kind) =>
      call(kind: kind);

  @override
  MusicMetadataResponseOneOf1 title(String title) => call(title: title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicMetadataResponseOneOf1 call({
    Object? artistCredits = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? isrcs = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
  }) {
    return MusicMetadataResponseOneOf1(
      artistCredits:
          artistCredits == const $CopyWithPlaceholder() || artistCredits == null
          ? _value.artistCredits
          // ignore: cast_nullable_to_non_nullable
          : artistCredits as List<ArtistCreditResponse>,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      isrcs: isrcs == const $CopyWithPlaceholder() || isrcs == null
          ? _value.isrcs
          // ignore: cast_nullable_to_non_nullable
          : isrcs as List<String>,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicMetadataResponseOneOf1KindEnum,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
    );
  }
}

extension $MusicMetadataResponseOneOf1CopyWith on MusicMetadataResponseOneOf1 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicMetadataResponseOneOf1.copyWith(...)` or `instanceOfMusicMetadataResponseOneOf1.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicMetadataResponseOneOf1CWProxy get copyWith =>
      _$MusicMetadataResponseOneOf1CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicMetadataResponseOneOf1 _$MusicMetadataResponseOneOf1FromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicMetadataResponseOneOf1', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['artist_credits', 'genres', 'isrcs', 'kind', 'title'],
  );
  final val = MusicMetadataResponseOneOf1(
    artistCredits: $checkedConvert(
      'artist_credits',
      (v) => (v as List<dynamic>)
          .map((e) => ArtistCreditResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    genres: $checkedConvert(
      'genres',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    isrcs: $checkedConvert(
      'isrcs',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$MusicMetadataResponseOneOf1KindEnumEnumMap,
        v,
        unknownValue: MusicMetadataResponseOneOf1KindEnum.unknownDefaultOpenApi,
      ),
    ),
    title: $checkedConvert('title', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'artistCredits': 'artist_credits'});

Map<String, dynamic> _$MusicMetadataResponseOneOf1ToJson(
  MusicMetadataResponseOneOf1 instance,
) => <String, dynamic>{
  'artist_credits': instance.artistCredits.map((e) => e.toJson()).toList(),
  'genres': instance.genres,
  'isrcs': instance.isrcs,
  'kind': _$MusicMetadataResponseOneOf1KindEnumEnumMap[instance.kind]!,
  'title': instance.title,
};

const _$MusicMetadataResponseOneOf1KindEnumEnumMap = {
  MusicMetadataResponseOneOf1KindEnum.recording: 'recording',
  MusicMetadataResponseOneOf1KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
