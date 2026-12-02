// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LoginResponseCWProxy {
  LoginResponse links(SelfLinks links);

  LoginResponse accessToken(String accessToken);

  LoginResponse expiresIn(int expiresIn);

  LoginResponse tokenType(String tokenType);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `LoginResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// LoginResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  LoginResponse call({
    SelfLinks links,
    String accessToken,
    int expiresIn,
    String tokenType,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfLoginResponse.copyWith(...)` or call `instanceOfLoginResponse.copyWith.fieldName(value)` for a single field.
class _$LoginResponseCWProxyImpl implements _$LoginResponseCWProxy {
  const _$LoginResponseCWProxyImpl(this._value);

  final LoginResponse _value;

  @override
  LoginResponse links(SelfLinks links) => call(links: links);

  @override
  LoginResponse accessToken(String accessToken) =>
      call(accessToken: accessToken);

  @override
  LoginResponse expiresIn(int expiresIn) => call(expiresIn: expiresIn);

  @override
  LoginResponse tokenType(String tokenType) => call(tokenType: tokenType);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `LoginResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// LoginResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  LoginResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? accessToken = const $CopyWithPlaceholder(),
    Object? expiresIn = const $CopyWithPlaceholder(),
    Object? tokenType = const $CopyWithPlaceholder(),
  }) {
    return LoginResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      accessToken:
          accessToken == const $CopyWithPlaceholder() || accessToken == null
          ? _value.accessToken
          // ignore: cast_nullable_to_non_nullable
          : accessToken as String,
      expiresIn: expiresIn == const $CopyWithPlaceholder() || expiresIn == null
          ? _value.expiresIn
          // ignore: cast_nullable_to_non_nullable
          : expiresIn as int,
      tokenType: tokenType == const $CopyWithPlaceholder() || tokenType == null
          ? _value.tokenType
          // ignore: cast_nullable_to_non_nullable
          : tokenType as String,
    );
  }
}

extension $LoginResponseCopyWith on LoginResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfLoginResponse.copyWith(...)` or `instanceOfLoginResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LoginResponseCWProxy get copyWith => _$LoginResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'LoginResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'access_token',
            'expires_in',
            'token_type',
          ],
        );
        final val = LoginResponse(
          links: $checkedConvert(
            '_links',
            (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
          ),
          accessToken: $checkedConvert('access_token', (v) => v as String),
          expiresIn: $checkedConvert('expires_in', (v) => (v as num).toInt()),
          tokenType: $checkedConvert('token_type', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'accessToken': 'access_token',
        'expiresIn': 'expires_in',
        'tokenType': 'token_type',
      },
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'access_token': instance.accessToken,
      'expires_in': instance.expiresIn,
      'token_type': instance.tokenType,
    };
