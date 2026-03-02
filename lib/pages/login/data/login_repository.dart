import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/login/domain/entity/token_data.dart';
import 'package:gic_mobile/pages/profile/data/provider/user_info_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/profile_support_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

import 'login_provider.dart';

abstract class ILoginRepository {
  Future<Either<ErrorResponse?, TokenData>> loginWithEmail({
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

  Future<Either<String?, ProfileSupportEntity>> profileSupport();

  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy();
}

class LoginRepository extends ILoginRepository {
  final ILoginProvider loginProvider;
  final IUserInfoProvider userInfoProvider;
  final IInfoGuideProvider infoGuideProvider;

  LoginRepository(
      this.loginProvider, this.userInfoProvider, this.infoGuideProvider);

  @override
  Future<Either<ErrorResponse?, TokenData>> loginWithEmail({
    required String email,
    required String password,
    required String deviceToken,
    required String oneSignalPlayerId,
    required String deviceType,
    required String? adjustAdId,
    required String? adjustIdfa,
    required String? adjustGoogleAdId,
  }) async {
    return loginProvider.loginEmail(
      email: email,
      password: password,
      deviceToken: deviceToken,
      oneSignalPlayerId: oneSignalPlayerId,
      deviceType: deviceType,
      adjustAdId: adjustAdId,
      adjustIdfa: adjustIdfa,
      adjustGoogleAdId: adjustGoogleAdId,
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
    return loginProvider.loginSosmed(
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
  Future<Either<String?, void>> resetPassword({
    required String email,
  }) {
    return loginProvider.resetPassword(email: email);
  }

  @override
  Future<Either<String?, ProfileSupportEntity>> profileSupport() async {
    return userInfoProvider.getProfileSupport();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy() {
    return infoGuideProvider.getGuideInfo(slugName: 'privacy-policy');
  }
}
