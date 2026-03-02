import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/login/domain/entity/token_data.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum LoginEndpoint {
  loginEmail,
  loginSosmed,
  resetPassword,
}

class LoginApiRoute implements ApiRouteConfigurable {
  final LoginEndpoint endpoint;

  LoginApiRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case LoginEndpoint.loginEmail:
        return RequestOptions(
          path: '/auth/login',
          method: ApiMethod.post,
        );

      case LoginEndpoint.loginSosmed:
        return RequestOptions(
          path: '/auth/social-sso/login',
          method: ApiMethod.post,
        );

      case LoginEndpoint.resetPassword:
        return RequestOptions(
          path: '/auth/reset',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class ILoginProvider {
  Future<Either<ErrorResponse?, TokenData>> loginEmail({
    required String email,
    required String password,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  });

  Future<Either<ErrorResponse?, TokenData>> loginSosmed({
    required String accessToken,
    required int providerId,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  });

  Future<Either<String?, void>> resetPassword({
    required String email,
  });
}

class LoginProvider implements ILoginProvider {
  final ApiClientService client;

  LoginProvider(this.client);

  @override
  Future<Either<ErrorResponse?, TokenData>> loginEmail({
    required String email,
    required String password,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  }) async {
    final data = {
      'email': email,
      'password': password,
      'firebase_token': deviceToken,
      'one_signal_player_id': oneSignalPlayerId,
      'device_info': deviceType,
      'adid': adjustAdId,
      'idfa': adjustIdfa,
      'gps_adid': adjustGoogleAdId,
    };

    final formData = FormData.fromMap(data);

    return client.request<TokenData>(
      route: LoginApiRoute(LoginEndpoint.loginEmail),
      decodeData: (data) => TokenData.fromJson(data),
      data: formData,
    );
  }

  @override
  Future<Either<ErrorResponse?, TokenData>> loginSosmed({
    required String accessToken,
    required int providerId,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  }) async {
    final data = {
      'access_token': accessToken,
      'provider_id': providerId,
      'firebase_token': deviceToken,
      'one_signal_player_id': oneSignalPlayerId,
      'device_info': deviceType,
      'adid': adjustAdId,
      'idfa': adjustIdfa,
      'gps_adid': adjustGoogleAdId,
    };

    final formData = FormData.fromMap(data);

    return client.request<TokenData>(
      route: LoginApiRoute(LoginEndpoint.loginSosmed),
      decodeData: (data) => TokenData.fromJson(data),
      data: formData,
    );
  }

  @override
  Future<Either<String?, void>> resetPassword({
    required String email,
  }) async {
    final data = {
      'email': email,
    };

    final res = await client.requestIgnoreData(
      route: LoginApiRoute(LoginEndpoint.resetPassword),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
