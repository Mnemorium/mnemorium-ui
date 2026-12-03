// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'decision_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DecisionResponseCWProxy {
  DecisionResponse allowed(bool allowed);

  DecisionResponse authPath(List<ResourceBody> authPath);

  DecisionResponse deniedBy(int? deniedBy);

  DecisionResponse matched(List<int> matched);

  DecisionResponse reason(String reason);

  DecisionResponse visibility(VisibilityWire visibility);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `DecisionResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DecisionResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  DecisionResponse call({
    bool allowed,
    List<ResourceBody> authPath,
    int? deniedBy,
    List<int> matched,
    String reason,
    VisibilityWire visibility,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfDecisionResponse.copyWith(...)` or call `instanceOfDecisionResponse.copyWith.fieldName(value)` for a single field.
class _$DecisionResponseCWProxyImpl implements _$DecisionResponseCWProxy {
  const _$DecisionResponseCWProxyImpl(this._value);

  final DecisionResponse _value;

  @override
  DecisionResponse allowed(bool allowed) => call(allowed: allowed);

  @override
  DecisionResponse authPath(List<ResourceBody> authPath) =>
      call(authPath: authPath);

  @override
  DecisionResponse deniedBy(int? deniedBy) => call(deniedBy: deniedBy);

  @override
  DecisionResponse matched(List<int> matched) => call(matched: matched);

  @override
  DecisionResponse reason(String reason) => call(reason: reason);

  @override
  DecisionResponse visibility(VisibilityWire visibility) =>
      call(visibility: visibility);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `DecisionResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DecisionResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  DecisionResponse call({
    Object? allowed = const $CopyWithPlaceholder(),
    Object? authPath = const $CopyWithPlaceholder(),
    Object? deniedBy = const $CopyWithPlaceholder(),
    Object? matched = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? visibility = const $CopyWithPlaceholder(),
  }) {
    return DecisionResponse(
      allowed: allowed == const $CopyWithPlaceholder() || allowed == null
          ? _value.allowed
          // ignore: cast_nullable_to_non_nullable
          : allowed as bool,
      authPath: authPath == const $CopyWithPlaceholder() || authPath == null
          ? _value.authPath
          // ignore: cast_nullable_to_non_nullable
          : authPath as List<ResourceBody>,
      deniedBy: deniedBy == const $CopyWithPlaceholder()
          ? _value.deniedBy
          // ignore: cast_nullable_to_non_nullable
          : deniedBy as int?,
      matched: matched == const $CopyWithPlaceholder() || matched == null
          ? _value.matched
          // ignore: cast_nullable_to_non_nullable
          : matched as List<int>,
      reason: reason == const $CopyWithPlaceholder() || reason == null
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String,
      visibility:
          visibility == const $CopyWithPlaceholder() || visibility == null
          ? _value.visibility
          // ignore: cast_nullable_to_non_nullable
          : visibility as VisibilityWire,
    );
  }
}

extension $DecisionResponseCopyWith on DecisionResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfDecisionResponse.copyWith(...)` or `instanceOfDecisionResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DecisionResponseCWProxy get copyWith => _$DecisionResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DecisionResponse _$DecisionResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DecisionResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'allowed',
          'auth_path',
          'matched',
          'reason',
          'visibility',
        ],
      );
      final val = DecisionResponse(
        allowed: $checkedConvert('allowed', (v) => v as bool),
        authPath: $checkedConvert(
          'auth_path',
          (v) => (v as List<dynamic>)
              .map((e) => ResourceBody.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        deniedBy: $checkedConvert('denied_by', (v) => (v as num?)?.toInt()),
        matched: $checkedConvert(
          'matched',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
        reason: $checkedConvert('reason', (v) => v as String),
        visibility: $checkedConvert(
          'visibility',
          (v) => $enumDecode(
            _$VisibilityWireEnumMap,
            v,
            unknownValue: VisibilityWire.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'authPath': 'auth_path', 'deniedBy': 'denied_by'});

Map<String, dynamic> _$DecisionResponseToJson(DecisionResponse instance) =>
    <String, dynamic>{
      'allowed': instance.allowed,
      'auth_path': instance.authPath.map((e) => e.toJson()).toList(),
      'denied_by': ?instance.deniedBy,
      'matched': instance.matched,
      'reason': instance.reason,
      'visibility': _$VisibilityWireEnumMap[instance.visibility]!,
    };

const _$VisibilityWireEnumMap = {
  VisibilityWire.PRIVATE: 'PRIVATE',
  VisibilityWire.PUBLIC: 'PUBLIC',
  VisibilityWire.RESTRICTED: 'RESTRICTED',
  VisibilityWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
