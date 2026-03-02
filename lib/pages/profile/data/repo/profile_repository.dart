import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/user_info_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/profile_support_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/social_media_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/user_info_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IProfileRepository {
  Future<Either<String?, UserInfoEntity>> getUserInfo();

  Future changePhotoProfile({required String photoPath});

  Future<Either<String?, void>> logout({
    String? firebaseToken,
    String? oneSignalPlayerId,
  });

  Future<Either<String?, ProfileSupportEntity>> getProfileSupport();

  Future<Either<String?, List<CommunityAndSocialMediaEntity>>> getCommunity();

  Future<Either<String?, List<CommunityAndSocialMediaEntity>>> getSocialMedia();

  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy();

  Future<Either<String?, InfoGuideEntity>> getFaq();

  Future<Either<String?, InfoGuideEntity>> getDeleteAccountInfo();

  Future<Either<ErrorResponse?, void>> deleteUserAccount({
    required String smsOtpCode,
    required String emailOtpCode,
    required String reason,
  });

  Future<Either<String?, RequestOtpEntity>> sendOtpEmailDeleteAccount();

  Future<Either<String?, RequestOtpEntity>> sendOtpPhoneDeleteAccount({
    required int type,
  });
}

class ProfileRepository implements IProfileRepository {
  final IUserInfoProvider userInfoProvider;
  final IInfoGuideProvider infoGuideProvider;

  ProfileRepository(
    this.userInfoProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, UserInfoEntity>> getUserInfo() async {
    return userInfoProvider.getUserInfo();
  }

  @override
  Future changePhotoProfile({required String photoPath}) {
    return userInfoProvider.changePhotoProfile(photoPath: photoPath);
  }

  @override
  Future<Either<String?, void>> logout({
    String? firebaseToken,
    String? oneSignalPlayerId,
  }) {
    return userInfoProvider.logout(
      firebaseToken: firebaseToken,
      oneSignalPlayerId: oneSignalPlayerId,
    );
  }

  @override
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport() async {
    return userInfoProvider.getProfileSupport();
  }

  @override
  Future<Either<String?, List<CommunityAndSocialMediaEntity>>> getCommunity() {
    return userInfoProvider.getCommunity();
  }

  @override
  Future<Either<String?, List<CommunityAndSocialMediaEntity>>> getSocialMedia() {
    return userInfoProvider.getSocialMedia();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy() {
    return infoGuideProvider.getGuideInfo(slugName: 'privacy-policy');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getFaq() {
    return infoGuideProvider.getGuideInfo(slugName: 'faq');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getDeleteAccountInfo() {
    return infoGuideProvider.getGuideInfo(slugName: 'delete-account');
  }

  @override
  Future<Either<ErrorResponse?, void>> deleteUserAccount({
    required String smsOtpCode,
    required String emailOtpCode,
    required String reason,
  }) {
    return userInfoProvider.deleteUserAccount(
      smsOtpCode: smsOtpCode,
      emailOtpCode: emailOtpCode,
      reason: reason,
    );
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendOtpEmailDeleteAccount() {
    return userInfoProvider.sendOtpEmailDeleteAccount();
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendOtpPhoneDeleteAccount({
    required int type,
  }) {
    return userInfoProvider.sendOtpPhoneDeleteAccount(type: type);
  }
}
