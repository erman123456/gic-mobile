import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/data/provider/user_info_provider.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/kyc_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'widget/utils.dart';

const formStatusEmpty = 0;
const formStatusProcessing = 1;
const formStatusAccepted = 2;
const formStatusRejected = 3;

/// Helper untuk api /user/user-info
class UserInfoUtils {
  final IUserInfoProvider _userInfoProvider = Get.find();
  final box = Hive.box('gic');

  bool get isEmailVerified =>
      box.get(PrefKey.isEmailVerified) ?? false;

  bool get isOtpVerified =>
      box.get(PrefKey.isOtpVerified) ?? false;

  bool get isPinActive => box.get(PrefKey.isPinActive) ?? false;

  bool get isNotificationOn =>
      box.get(PrefKey.isPushNotificationOn) ?? false;

  int get notificationCount =>
      box.get(PrefKey.notificationCount) ?? 0;

  int get userMemberId => box.get(PrefKey.userMemberId) ?? -1;

  String? get firstName => box.get(PrefKey.userFirstName);

  String? get lastName => box.get(PrefKey.userLastName);

  String? get fullName => firstName == null ? null : '$firstName $lastName';

  String? get email => box.get(PrefKey.userEmail);

  String? get referralLink => box.get(PrefKey.referralLink);

  String? get phone => box.get(PrefKey.userPhone);

  String? get image => box.get(PrefKey.userImage);

  int get kycStatus => box.get(PrefKey.userKycStatus) ?? 0;

  String? get kycStatusName =>
      box.get(PrefKey.userKycStatusName);

  int get advancedVerificationStatus =>
      box.get(PrefKey.userAdvancedVerificationStatus) ?? 0;

  String? get advancedVerificationStatusName =>
      box.get(PrefKey.userAdvancedVerificationStatusName);

  bool get isKycApproved => kycStatus == StatusUtil.approved;

  bool get isKycPending => kycStatus == StatusUtil.pending;

  bool get isKycRejected => kycStatus == StatusUtil.rejected;

  Future<Either<String?, void>> updateLocalUserInfo() async {
    final authTokenService = Get.find<AuthTokenService>();
    if (!authTokenService.isAuthenticated.value) {
      return const Left('Not logged in');
    }

    final res = await _userInfoProvider.getUserInfo();

    return res.map((r) {
      box.put(PrefKey.isEmailVerified, r.isEmailVerified);
      box.put(PrefKey.isOtpVerified, r.isOtpVerified);
      box.put(PrefKey.isPushNotificationOn, r.isPushNotificationOn);
      box.put(PrefKey.notificationCount, r.notificationCount);
      box.put(PrefKey.isPinActive, r.isPinActive);

      // biometric enggak bisa aktif klo pin mati
      if (!r.isPinActive) {
        box.put(PrefKey.isBiometricsActive, false);
      }

      box.put(PrefKey.userMemberId, r.memberId);
      box.put(PrefKey.userFirstName, r.firstName);
      box.put(PrefKey.userLastName, r.lastName);
      box.put(PrefKey.userEmail, r.email);
      box.put(PrefKey.referralLink, r.referralLink);
      box.put(PrefKey.userPhone, r.phoneNumber);
      box.put(PrefKey.userImage, r.image);

      box.put(PrefKey.userKycStatus, r.memberKycStatus);
      box.put(PrefKey.userKycStatusName, r.memberKycStatusName);
      box.put(
        PrefKey.userAdvancedVerificationStatus,
        r.memberAdvancedVerificationStatus,
      );
      box.put(
        PrefKey.userAdvancedVerificationStatusName,
        r.memberAdvancedVerificationStatusName,
      );

      // set language
      Get.find<LanguageService>().changeLocale(r.language);
    });
  }

  void clearLocalUserInfo() {
    box.delete(PrefKey.isEmailVerified);
    box.delete(PrefKey.isOtpVerified);
    box.delete(PrefKey.isPinActive);
    box.delete(PrefKey.isPushNotificationOn);
    box.delete(PrefKey.notificationCount);

    box.delete(PrefKey.userMemberId);
    box.delete(PrefKey.userFirstName);
    box.delete(PrefKey.userLastName);
    box.delete(PrefKey.userEmail);
    box.delete(PrefKey.referralLink);
    box.delete(PrefKey.userPhone);
    box.delete(PrefKey.userImage);

    box.delete(PrefKey.userKycStatus);
    box.delete(PrefKey.userKycStatusName);
    box.delete(PrefKey.userAdvancedVerificationStatus);
    box.delete(PrefKey.userAdvancedVerificationStatusName);
  }

  Future<void> logout() async {
    await _userInfoProvider.logout();
    clearLocalUserInfo();
    Get.find<AuthTokenService>().clearToken();
  }

  /// check current user status, then go to next journey
  /// NOTE: this will return void, always check for user status again after calling
  /// this because user can just tap back to close routes
  /// login/register -> email verification -> otp verification -> kyc
  Future<void> nextUserJourney({
    required VoidCallback?
        journeyCompleteCallback, // only called if kyc is approved
  }) async {
    if (AuthTokenService.to.isAuthenticated.isFalse) {
      Get.toNamed(Routes.login);
      return;
    }

    if (!isEmailVerified) {
      Get.toNamed(Routes.emailVerification);
      return;
    }

    if (!isOtpVerified) {
      Get.toNamed(Routes.otpVerification);
      return;
    }

    if (kycStatus == StatusUtil.notSubmitted ||
        kycStatus == StatusUtil.rejected) {
      KycRoutes.goToMain();
      return;
    }

    if (kycStatus == StatusUtil.pending) {
      KycRoutes.goToBeingVerified();
      return;
    }

    if (kycStatus == StatusUtil.approved) {
      journeyCompleteCallback?.call();
      return;
    }

    return errorSnackbar('user status not found');
  }
}
