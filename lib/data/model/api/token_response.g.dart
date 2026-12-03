// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TokenResponseCWProxy {
  TokenResponse links(SelfLinks links);

  TokenResponse accessToken(String accessToken);

  TokenResponse expiresIn(int expiresIn);

  TokenResponse tokenType(String tokenType);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TokenResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TokenResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  TokenResponse call({
    SelfLinks links,
    String accessToken,
    int expiresIn,
    String tokenType,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTokenResponse.copyWith(...)` or call `instanceOfTokenResponse.copyWith.fieldName(value)` for a single field.
class _$TokenResponseCWProxyImpl implements _$TokenResponseCWProxy {
  const _$TokenResponseCWProxyImpl(this._value);

  final TokenResponse _value;

  @override
  TokenResponse links(SelfLinks links) => call(links: links);

  @override
  TokenResponse accessToken(String accessToken) =>
      call(accessToken: accessToken);

  @override
  TokenResponse expiresIn(int expiresIn) => call(expiresIn: expiresIn);

  @override
  TokenResponse tokenType(String tokenType) => call(tokenType: tokenType);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TokenResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TokenResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TokenResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? accessToken = const $CopyWithPlaceholder(),
    Object? expiresIn = const $CopyWithPlaceholder(),
    Object? tokenType = const $CopyWithPlaceholder(),
  }) {
    return TokenResponse(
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

extension $TokenResponseCopyWith on TokenResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTokenResponse.copyWith(...)` or `instanceOfTokenResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TokenResponseCWProxy get copyWith => _$TokenResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'TokenResponse',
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
        final val = TokenResponse(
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

Map<String, dynamic> _$TokenResponseToJson(TokenResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'access_token': instance.accessToken,
      'expires_in': instance.expiresIn,
      'token_type': instance.tokenType,
    };
