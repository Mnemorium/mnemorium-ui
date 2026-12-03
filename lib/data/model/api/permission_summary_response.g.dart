// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_summary_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PermissionSummaryResponseCWProxy {
  PermissionSummaryResponse links(SelfLinks links);

  PermissionSummaryResponse decision(DecisionResponse? decision);

  PermissionSummaryResponse grants(List<GrantBody> grants);

  PermissionSummaryResponse role(Role role);

  PermissionSummaryResponse userId(int userId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PermissionSummaryResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PermissionSummaryResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PermissionSummaryResponse call({
    SelfLinks links,
    DecisionResponse? decision,
    List<GrantBody> grants,
    Role role,
    int userId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPermissionSummaryResponse.copyWith(...)` or call `instanceOfPermissionSummaryResponse.copyWith.fieldName(value)` for a single field.
class _$PermissionSummaryResponseCWProxyImpl
    implements _$PermissionSummaryResponseCWProxy {
  const _$PermissionSummaryResponseCWProxyImpl(this._value);

  final PermissionSummaryResponse _value;

  @override
  PermissionSummaryResponse links(SelfLinks links) => call(links: links);

  @override
  PermissionSummaryResponse decision(DecisionResponse? decision) =>
      call(decision: decision);

  @override
  PermissionSummaryResponse grants(List<GrantBody> grants) =>
      call(grants: grants);

  @override
  PermissionSummaryResponse role(Role role) => call(role: role);

  @override
  PermissionSummaryResponse userId(int userId) => call(userId: userId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PermissionSummaryResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PermissionSummaryResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PermissionSummaryResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? decision = const $CopyWithPlaceholder(),
    Object? grants = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? userId = const $CopyWithPlaceholder(),
  }) {
    return PermissionSummaryResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      decision: decision == const $CopyWithPlaceholder()
          ? _value.decision
          // ignore: cast_nullable_to_non_nullable
          : decision as DecisionResponse?,
      grants: grants == const $CopyWithPlaceholder() || grants == null
          ? _value.grants
          // ignore: cast_nullable_to_non_nullable
          : grants as List<GrantBody>,
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as Role,
      userId: userId == const $CopyWithPlaceholder() || userId == null
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as int,
    );
  }
}

extension $PermissionSummaryResponseCopyWith on PermissionSummaryResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPermissionSummaryResponse.copyWith(...)` or `instanceOfPermissionSummaryResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PermissionSummaryResponseCWProxy get copyWith =>
      _$PermissionSummaryResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PermissionSummaryResponse _$PermissionSummaryResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PermissionSummaryResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'grants', 'role', 'user_id']);
  final val = PermissionSummaryResponse(
    links: $checkedConvert(
      '_links',
      (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
    ),
    decision: $checkedConvert(
      'decision',
      (v) => v == null
          ? null
          : DecisionResponse.fromJson(v as Map<String, dynamic>),
    ),
    grants: $checkedConvert(
      'grants',
      (v) => (v as List<dynamic>)
          .map((e) => GrantBody.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    role: $checkedConvert(
      'role',
      (v) => $enumDecode(
        _$RoleEnumMap,
        v,
        unknownValue: Role.unknownDefaultOpenApi,
      ),
    ),
    userId: $checkedConvert('user_id', (v) => (v as num).toInt()),
  );
  return val;
}, fieldKeyMap: const {'links': '_links', 'userId': 'user_id'});

Map<String, dynamic> _$PermissionSummaryResponseToJson(
  PermissionSummaryResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'decision': ?instance.decision?.toJson(),
  'grants': instance.grants.map((e) => e.toJson()).toList(),
  'role': _$RoleEnumMap[instance.role]!,
  'user_id': instance.userId,
};

const _$RoleEnumMap = {
  Role.ADMIN: 'ADMIN',
  Role.STANDARD: 'STANDARD',
  Role.unknownDefaultOpenApi: 'unknown_default_open_api',
};
