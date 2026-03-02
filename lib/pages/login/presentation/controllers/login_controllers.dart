import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/login/data/login_repository.dart';
import 'package:gic_mobile/pages/login/domain/entity/token_data.dart';
import 'package:gic_mobile/pages/login/presentation/views/reset_password_success_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/sosmed_login_helper.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LoginController extends GetxController {
  String? deviceType;
  String? deviceToken;

  String? oneSignalPlayerId;
  String? adjustAdId;
  String? adjustIdfa;
  String? adjustGoogleAdId;

  final tnc = ''.obs;
  final privacyPolicy = ''.obs;

  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final isLoginLoading = false.obs;

  final resetPassFormKey = GlobalKey<FormState>();
  final resetPassEmailCtrl = TextEditingController();
  final isResetPassLoading = false.obs;
  final isResetPassValid = false.obs;

  final ILoginRepository repo;

  LoginController(this.repo);

  @override
  void onInit() {
    getDeviceTokenAndType();
    getTncUrl();
    profileSupport();

    super.onInit();
  }

  Future<void> getDeviceTokenAndType() async {
    final box = Hive.box('gic');
    // deviceToken = GetStorage().read<String>(PrefKey.deviceToken) ?? '-';
    deviceToken = '-';

    oneSignalPlayerId = box.get(PrefKey.oneSignalPlayerId) ?? '-';
    adjustAdId = box.get(PrefKey.adjustAdId);
    adjustIdfa = box.get(PrefKey.adjustIdfa);
    adjustGoogleAdId = box.get(PrefKey.adjustGoogleAdId);

    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      deviceType = androidInfo.model;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceType = iosInfo.model;
    }
  }

  Future<void> getTncUrl() async {
    final res = await repo.profileSupport();
    res.fold((l) => errorSnackbar(l), (r) {
      tnc.value = r.termsAndCondition;
    });
  }

  Future<void> setTokenAndGoToNextPage(TokenData tokenData) async {
    final authToken = Get.find<AuthTokenService>();
    authToken.setToken(
      expiresIn: tokenData.expiresIn,
      accessToken: tokenData.accessToken,
      refreshToken: tokenData.refreshToken,
    );

    final userInfo = UserInfoUtils();
    await userInfo.updateLocalUserInfo();

    if (!userInfo.isEmailVerified) {
      Get.offAndToNamed(Routes.emailVerification);
      return;
    }

    if (!userInfo.isOtpVerified) {
      Get.offAndToNamed(Routes.otpVerification);
      return;
    }

    Get.back();
  }

  Future<void> doLoginEmail() async {
    if (formKey.currentState?.validate() ?? false) {
      AnalyticsHandler.logEvent(name: 'trc_login');
      AdjustGicConfig.logEvent(eventName: 'adj_login');

      isLoginLoading.value = true;

      final res = await repo.loginWithEmail(
        email: emailCtrl.text,
        password: passwordCtrl.text,
        deviceToken: deviceToken ?? '-',
        oneSignalPlayerId: oneSignalPlayerId ?? '-',
        deviceType: deviceType ?? '-',
        adjustAdId: adjustAdId,
        adjustIdfa: adjustIdfa,
        adjustGoogleAdId: adjustGoogleAdId,
      );

      res.fold(
        (fail) {
          isLoginLoading.value = false;
          errorSnackbar(fail?.message);
        },
        (res) async {
          await setTokenAndGoToNextPage(res);
          isLoginLoading.value = false;
        },
      );

      return;
    }
  }

  Future<void> doLoginWithFb() async {
    showProgressDialog();
    final fbRes = await SosmedLoginHelper.facebookLogin();
    showProgressDialog(show: false);

    fbRes.fold(
      (l) => errorSnackbar(l),
      (r) async {
        await doLoginSosmed(
          accessToken: r,
          providerId: SosmedLoginHelper.facebook,
        );

        SosmedLoginHelper.facebookLogout();
      },
    );
  }

  Future<void> doLoginWithGoogle() async {
    showProgressDialog();
    final googleRes = await SosmedLoginHelper.googleLogin();
    showProgressDialog(show: false);

    googleRes.fold(
      (l) => errorSnackbar(l),
      (r) async {
        await doLoginSosmed(
          accessToken: r,
          providerId: SosmedLoginHelper.google,
        );

        SosmedLoginHelper.googleLogout();
      },
    );
  }

  Future<void> doLoginWithApple() async {
    showProgressDialog();
    final googleRes = await SosmedLoginHelper.googleLogin();
    showProgressDialog(show: false);

    googleRes.fold(
      (l) => errorSnackbar(l),
      (r) async {
        await doLoginSosmed(
          accessToken: r,
          providerId: SosmedLoginHelper.google,
        );

        SosmedLoginHelper.googleLogout();
      },
    );
  }

  Future<void> doLoginSosmed({
    required String accessToken,
    required int providerId,
  }) async {
    AnalyticsHandler.logEvent(name: 'trc_login');
    AdjustGicConfig.logEvent(eventName: 'adj_login');

    final res = await repo.loginSosmed(
      accessToken: accessToken,
      providerId: providerId,
      deviceToken: deviceToken ?? '-',
      oneSignalPlayerId: oneSignalPlayerId ?? '-',
      deviceType: deviceType ?? '-',
      adjustAdId: adjustAdId,
      adjustIdfa: adjustIdfa,
      adjustGoogleAdId: adjustGoogleAdId,
    );

    res.fold(
      (fail) => errorSnackbar(fail?.message),
      (res) async => await setTokenAndGoToNextPage(res),
    );
  }

  void onForgotPassword() => Get.toNamed(Routes.login + Routes.resetPassword);

  void validateResetPassword() => isResetPassValid.value =
      resetPassFormKey.currentState?.validate() ?? false;

  Future<void> resetPassword() async {
    final formValid = resetPassFormKey.currentState?.validate() ?? false;

    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_forget_password');

    isResetPassLoading.value = true;
    final res = await repo.resetPassword(email: resetPassEmailCtrl.text);
    isResetPassLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => Get.off(
        () => ResetPasswordSuccessView(
          email: resetPassEmailCtrl.text,
        ),
      ),
    );
  }

// api implement
  Future<void> profileSupport() async {
    final getPrivacyPolicy = await repo.getPrivacyPolicy();
    getPrivacyPolicy.fold(
      (l) => errorSnackbar(l),
      (r) => privacyPolicy.value = r.description,
    );
  }
}
