import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/login/domain/entity/token_data.dart';
import 'package:gic_mobile/pages/profile/data/provider/user_info_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/profile_support_entity.dart';
import 'package:gic_mobile/pages/register/data/register_provider.dart';
import 'package:gic_mobile/pages/register/domain/entity/phone_area_code_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IRegisterRepository {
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

  Future<Either<String?, void>> verifyOtp({required String otpCode});

  Future<Either<String?, ProfileSupportEntity>> getProfileSupport();

  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy();
}

class RegisterRepository implements IRegisterRepository {
  final IRegisterProvider provider;
  final IUserInfoProvider userInfoProvider;
  final IInfoGuideProvider infoGuideProvider;

  RegisterRepository(
    this.provider,
    this.userInfoProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, List<PhoneAreaCodeEntity>>> getPhoneAreaCode() {
    return provider.getPhoneAreaCode();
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
    return provider.register(
      email: email,
      password: password,
      phoneNumber: phoneNumber,
      referralEmail: referralEmail,
      deviceToken: deviceToken,
      oneSignalPlayerId: oneSignalPlayerId,
      deviceType: deviceType,
      adjustAdId: adjustAdId,
      adjustIdfa: adjustIdfa,
      adjustGoogleAdId: adjustGoogleAdId,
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
    return provider.registerSosmed(
      phoneNumber: phoneNumber,
      referralEmail: referralEmail,
      accessToken: accessToken,
      providerId: providerId,
      deviceToken: deviceToken,
      oneSignalPlayerId: oneSignalPlayerId,
      deviceType: deviceType,
      adjustAdId: adjustAdId,
      adjustIdfa: adjustIdfa,
      adjustGoogleAdId: adjustGoogleAdId,
    );
  }

  @override
  Future<Either<String?, void>> sendOtp({
    required String phoneNumber,
    required int otpType,
  }) {
    return provider.sendOtp(
      phoneNumber: phoneNumber,
      otpType: otpType,
    );
  }

  @override
  Future<Either<String?, void>> verifyOtp({required String otpCode}) {
    return provider.verifyOtp(otpCode);
  }

  @override
  Future<Either<String?, void>> resendActivation() {
    return provider.resendActivation();
  }

  @override
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport() async {
    return userInfoProvider.getProfileSupport();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy() {
    return infoGuideProvider.getGuideInfo(slugName: 'privacy-policy');
  }
}
