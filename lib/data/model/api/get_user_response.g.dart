// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GetUserResponseCWProxy {
  GetUserResponse links(SelfLinks links);

  GetUserResponse email(String? email);

  GetUserResponse id(int id);

  GetUserResponse role(Role role);

  GetUserResponse username(String username);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GetUserResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GetUserResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  GetUserResponse call({
    SelfLinks links,
    String? email,
    int id,
    Role role,
    String username,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGetUserResponse.copyWith(...)` or call `instanceOfGetUserResponse.copyWith.fieldName(value)` for a single field.
class _$GetUserResponseCWProxyImpl implements _$GetUserResponseCWProxy {
  const _$GetUserResponseCWProxyImpl(this._value);

  final GetUserResponse _value;

  @override
  GetUserResponse links(SelfLinks links) => call(links: links);

  @override
  GetUserResponse email(String? email) => call(email: email);

  @override
  GetUserResponse id(int id) => call(id: id);

  @override
  GetUserResponse role(Role role) => call(role: role);

  @override
  GetUserResponse username(String username) => call(username: username);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GetUserResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GetUserResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GetUserResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? username = const $CopyWithPlaceholder(),
  }) {
    return GetUserResponse(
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

extension $GetUserResponseCopyWith on GetUserResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGetUserResponse.copyWith(...)` or `instanceOfGetUserResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GetUserResponseCWProxy get copyWith => _$GetUserResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserResponse _$GetUserResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GetUserResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['_links', 'id', 'role', 'username'],
      );
      final val = GetUserResponse(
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

Map<String, dynamic> _$GetUserResponseToJson(GetUserResponse instance) =>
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
