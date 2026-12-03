// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_apply_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoApplyRequestCWProxy {
  VideoApplyRequest reference(VideoApplyReferenceRequest reference);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoApplyRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoApplyRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoApplyRequest call({VideoApplyReferenceRequest reference});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoApplyRequest.copyWith(...)` or call `instanceOfVideoApplyRequest.copyWith.fieldName(value)` for a single field.
class _$VideoApplyRequestCWProxyImpl implements _$VideoApplyRequestCWProxy {
  const _$VideoApplyRequestCWProxyImpl(this._value);

  final VideoApplyRequest _value;

  @override
  VideoApplyRequest reference(VideoApplyReferenceRequest reference) =>
      call(reference: reference);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoApplyRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoApplyRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoApplyRequest call({Object? reference = const $CopyWithPlaceholder()}) {
    return VideoApplyRequest(
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as VideoApplyReferenceRequest,
    );
  }
}

extension $VideoApplyRequestCopyWith on VideoApplyRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoApplyRequest.copyWith(...)` or `instanceOfVideoApplyRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoApplyRequestCWProxy get copyWith =>
      _$VideoApplyRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoApplyRequest _$VideoApplyRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('VideoApplyRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reference']);
      final val = VideoApplyRequest(
        reference: $checkedConvert(
          'reference',
          (v) => VideoApplyReferenceRequest.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$VideoApplyRequestToJson(VideoApplyRequest instance) =>
    <String, dynamic>{'reference': instance.reference.toJson()};
