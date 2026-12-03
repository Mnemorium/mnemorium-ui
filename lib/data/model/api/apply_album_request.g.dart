// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_album_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApplyAlbumRequestCWProxy {
  ApplyAlbumRequest placements(List<ApplyPlacementRequest>? placements);

  ApplyAlbumRequest reference(ApplyReferenceRequest reference);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApplyAlbumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplyAlbumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  ApplyAlbumRequest call({
    List<ApplyPlacementRequest>? placements,
    ApplyReferenceRequest reference,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfApplyAlbumRequest.copyWith(...)` or call `instanceOfApplyAlbumRequest.copyWith.fieldName(value)` for a single field.
class _$ApplyAlbumRequestCWProxyImpl implements _$ApplyAlbumRequestCWProxy {
  const _$ApplyAlbumRequestCWProxyImpl(this._value);

  final ApplyAlbumRequest _value;

  @override
  ApplyAlbumRequest placements(List<ApplyPlacementRequest>? placements) =>
      call(placements: placements);

  @override
  ApplyAlbumRequest reference(ApplyReferenceRequest reference) =>
      call(reference: reference);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApplyAlbumRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplyAlbumRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ApplyAlbumRequest call({
    Object? placements = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
  }) {
    return ApplyAlbumRequest(
      placements: placements == const $CopyWithPlaceholder()
          ? _value.placements
          // ignore: cast_nullable_to_non_nullable
          : placements as List<ApplyPlacementRequest>?,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as ApplyReferenceRequest,
    );
  }
}

extension $ApplyAlbumRequestCopyWith on ApplyAlbumRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfApplyAlbumRequest.copyWith(...)` or `instanceOfApplyAlbumRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApplyAlbumRequestCWProxy get copyWith =>
      _$ApplyAlbumRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplyAlbumRequest _$ApplyAlbumRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ApplyAlbumRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reference']);
      final val = ApplyAlbumRequest(
        placements: $checkedConvert(
          'placements',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) =>
                    ApplyPlacementRequest.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        reference: $checkedConvert(
          'reference',
          (v) => ApplyReferenceRequest.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ApplyAlbumRequestToJson(ApplyAlbumRequest instance) =>
    <String, dynamic>{
      'placements': ?instance.placements?.map((e) => e.toJson()).toList(),
      'reference': instance.reference.toJson(),
    };
