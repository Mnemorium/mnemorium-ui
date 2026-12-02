// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_edition_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicEditionResponseCWProxy {
  MusicEditionResponse country(String? country);

  MusicEditionResponse mediums(List<MusicMediumResponse> mediums);

  MusicEditionResponse reference(MusicReferenceResponse reference);

  MusicEditionResponse releaseDate(DateTime? releaseDate);

  MusicEditionResponse status(String? status);

  MusicEditionResponse title(String title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicEditionResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicEditionResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicEditionResponse call({
    String? country,
    List<MusicMediumResponse> mediums,
    MusicReferenceResponse reference,
    DateTime? releaseDate,
    String? status,
    String title,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicEditionResponse.copyWith(...)` or call `instanceOfMusicEditionResponse.copyWith.fieldName(value)` for a single field.
class _$MusicEditionResponseCWProxyImpl
    implements _$MusicEditionResponseCWProxy {
  const _$MusicEditionResponseCWProxyImpl(this._value);

  final MusicEditionResponse _value;

  @override
  MusicEditionResponse country(String? country) => call(country: country);

  @override
  MusicEditionResponse mediums(List<MusicMediumResponse> mediums) =>
      call(mediums: mediums);

  @override
  MusicEditionResponse reference(MusicReferenceResponse reference) =>
      call(reference: reference);

  @override
  MusicEditionResponse releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  @override
  MusicEditionResponse status(String? status) => call(status: status);

  @override
  MusicEditionResponse title(String title) => call(title: title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicEditionResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicEditionResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicEditionResponse call({
    Object? country = const $CopyWithPlaceholder(),
    Object? mediums = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
  }) {
    return MusicEditionResponse(
      country: country == const $CopyWithPlaceholder()
          ? _value.country
          // ignore: cast_nullable_to_non_nullable
          : country as String?,
      mediums: mediums == const $CopyWithPlaceholder() || mediums == null
          ? _value.mediums
          // ignore: cast_nullable_to_non_nullable
          : mediums as List<MusicMediumResponse>,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as MusicReferenceResponse,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String?,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
    );
  }
}

extension $MusicEditionResponseCopyWith on MusicEditionResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicEditionResponse.copyWith(...)` or `instanceOfMusicEditionResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicEditionResponseCWProxy get copyWith =>
      _$MusicEditionResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicEditionResponse _$MusicEditionResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicEditionResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['mediums', 'reference', 'title']);
  final val = MusicEditionResponse(
    country: $checkedConvert('country', (v) => v as String?),
    mediums: $checkedConvert(
      'mediums',
      (v) => (v as List<dynamic>)
          .map((e) => MusicMediumResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    reference: $checkedConvert(
      'reference',
      (v) => MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    releaseDate: $checkedConvert(
      'release_date',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    status: $checkedConvert('status', (v) => v as String?),
    title: $checkedConvert('title', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'releaseDate': 'release_date'});

Map<String, dynamic> _$MusicEditionResponseToJson(
  MusicEditionResponse instance,
) => <String, dynamic>{
  'country': ?instance.country,
  'mediums': instance.mediums.map((e) => e.toJson()).toList(),
  'reference': instance.reference.toJson(),
  'release_date': ?instance.releaseDate?.toIso8601String(),
  'status': ?instance.status,
  'title': instance.title,
};
