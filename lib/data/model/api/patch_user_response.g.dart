// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_user_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchUserResponseCWProxy {
  PatchUserResponse links(SelfLinks links);

  PatchUserResponse email(String? email);

  PatchUserResponse id(int id);

  PatchUserResponse role(Role role);

  PatchUserResponse username(String username);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchUserResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchUserResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchUserResponse call({
    SelfLinks links,
    String? email,
    int id,
    Role role,
    String username,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchUserResponse.copyWith(...)` or call `instanceOfPatchUserResponse.copyWith.fieldName(value)` for a single field.
class _$PatchUserResponseCWProxyImpl implements _$PatchUserResponseCWProxy {
  const _$PatchUserResponseCWProxyImpl(this._value);

  final PatchUserResponse _value;

  @override
  PatchUserResponse links(SelfLinks links) => call(links: links);

  @override
  PatchUserResponse email(String? email) => call(email: email);

  @override
  PatchUserResponse id(int id) => call(id: id);

  @override
  PatchUserResponse role(Role role) => call(role: role);

  @override
  PatchUserResponse username(String username) => call(username: username);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchUserResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchUserResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchUserResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? username = const $CopyWithPlaceholder(),
  }) {
    return PatchUserResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as Role,
      username: username == const $CopyWithPlaceholder() || username == null
          ? _value.username
          // ignore: cast_nullable_to_non_nullable
          : username as String,
    );
  }
}

extension $PatchUserResponseCopyWith on PatchUserResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchUserResponse.copyWith(...)` or `instanceOfPatchUserResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchUserResponseCWProxy get copyWith =>
      _$PatchUserResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchUserResponse _$PatchUserResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PatchUserResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['_links', 'id', 'role', 'username'],
      );
      final val = PatchUserResponse(
        links: $checkedConvert(
          '_links',
          (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
        ),
        email: $checkedConvert('email', (v) => v as String?),
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$RoleEnumMap,
            v,
            unknownValue: Role.unknownDefaultOpenApi,
          ),
        ),
        username: $checkedConvert('username', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$PatchUserResponseToJson(PatchUserResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'email': ?instance.email,
      'id': instance.id,
      'role': _$RoleEnumMap[instance.role]!,
      'username': instance.username,
    };

const _$RoleEnumMap = {
  Role.ADMIN: 'ADMIN',
  Role.STANDARD: 'STANDARD',
  Role.unknownDefaultOpenApi: 'unknown_default_open_api',
};
