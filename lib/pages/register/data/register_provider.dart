import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/login/domain/entity/token_data.dart';
import 'package:gic_mobile/pages/register/domain/entity/phone_area_code_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum RegisterEndpoint {
  register,
  registerSosmed,
  resendActivation,
  verifyOtp,
  sendOtp,
  getPhoneAreaCode,
}

class RegisterRoute implements ApiRouteConfigurable {
  final RegisterEndpoint endpoint;

  RegisterRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case RegisterEndpoint.register:
        return RequestOptions(
          path: '/auth/register',
          method: ApiMethod.post,
        );

      case RegisterEndpoint.registerSosmed:
        return RequestOptions(
          path: '/auth/social-sso/register',
          method: ApiMethod.post,
        );

      case RegisterEndpoint.resendActivation:
        return RequestOptions(
          path: '/auth/resend-token',
          method: ApiMethod.post,
        );

      case RegisterEndpoint.verifyOtp:
        return RequestOptions(
          path: '/auth/verify-otp',
          method: ApiMethod.post,
        );

      case RegisterEndpoint.sendOtp:
        return RequestOptions(
          path: '/auth/send-otp',
          method: ApiMethod.post,
        );

      case RegisterEndpoint.getPhoneAreaCode:
        return RequestOptions(
          path: '/auth/phone-code-list',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IRegisterProvider {
  Future<Either<String?, List<PhoneAreaCodeEntity>>> getPhoneAreaCode();

  Future<Either<ErrorResponse?, TokenData>> register({
    required String email,
    required String password,
    required String phoneNumber,
    required String referralEmail,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  });

  Future<Either<ErrorResponse?, TokenData>> registerSosmed({
    required String phoneNumber,
    required String referralEmail,
    required String accessToken,
    required int providerId,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  });

  Future<Either<String?, void>> resendActivation();

  Future<Either<String?, void>> sendOtp({
    required String phoneNumber,
    required int otpType,
  });

  Future<Either<String?, void>> verifyOtp(String otpCode);
}

class RegisterProvider implements IRegisterProvider {
  final ApiClientService client;

  RegisterProvider(this.client);

  @override
  Future<Either<String?, List<PhoneAreaCodeEntity>>> getPhoneAreaCode() async {
    final res = await client.requestList<PhoneAreaCodeEntity>(
      route: RegisterRoute(RegisterEndpoint.getPhoneAreaCode),
      decodeData: (data) => PhoneAreaCodeEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, TokenData>> register({
    required String email,
    required String password,
    required String phoneNumber,
    required String referralEmail,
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
      'phone_number': phoneNumber,
      'referral_email': referralEmail,
      'firebase_token': deviceToken,
      'one_signal_player_id': oneSignalPlayerId,
      'device_info': deviceType,
      'adid': adjustAdId,
      'idfa': adjustIdfa,
      'gps_adid': adjustGoogleAdId,
    };

    final formData = FormData.fromMap(data);

    return client.request<TokenData>(
      route: RegisterRoute(RegisterEndpoint.register),
      decodeData: (data) => TokenData.fromJson(data),
      data: formData,
    );
  }

  @override
  Future<Either<ErrorResponse?, TokenData>> registerSosmed({
    required String phoneNumber,
    required String referralEmail,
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
      'phone_number': phoneNumber,
      'referral_email': referralEmail,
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
      route: RegisterRoute(RegisterEndpoint.registerSosmed),
      decodeData: (data) => TokenData.fromJson(data),
      data: formData,
    );
  }

  @override
  Future<Either<String?, void>> resendActivation() async {
    final res = await client.requestIgnoreData(
      route: RegisterRoute(RegisterEndpoint.resendActivation),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendOtp({
    required String phoneNumber,
    required int otpType,
  }) async {
    final data = {
      'phone_number': phoneNumber,
      'otp_type': otpType,
    };

    final res = await client.requestIgnoreData(
      route: RegisterRoute(RegisterEndpoint.sendOtp),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> verifyOtp(String otpCode) async {
    final data = {
      'otp_code': otpCode,
    };

    final res = await client.requestIgnoreData(
      route: RegisterRoute(RegisterEndpoint.verifyOtp),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
