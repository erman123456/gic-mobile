class TokenData {
  late String tokenType;
  late String accessToken;
  late String refreshToken;
  late int expiresIn;

  TokenData.fromJson(dynamic data) {
    tokenType = data['token_type'] as String? ?? '';
    expiresIn = data['expires_in'] as int? ?? 0;
    accessToken = data['access_token'] as String? ?? '';
    refreshToken = data['refresh_token'] as String? ?? '';
  }
}
