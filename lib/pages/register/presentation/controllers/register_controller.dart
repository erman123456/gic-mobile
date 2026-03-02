import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/register/data/register_repository.dart';
import 'package:gic_mobile/pages/register/domain/entity/register_fail_entity.dart';
import 'package:gic_mobile/pages/register/presentation/view/sosmed_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/sosmed_login_helper.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RegisterController extends GetxController {
  String? deviceType;
  String? deviceToken;
  String? oneSignalPlayerId;
  String? adjustAdId;
  String? adjustIdfa;
  String? adjustGoogleAdId;

  String? accessToken;
  int? providerId;

  final tnc = ''.obs;
  final privacyPolicy = ''.obs;

  final sosmedFormKey = GlobalKey<FormState>();

  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final phoneNumberCtrl = TextEditingController();
  final referralEmailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  final phoneAreaList = <Tuple2<String, String>>[].obs;
  final phoneArea = const Tuple2("+62", "Indonesia").obs;

  final emailErrMsg = Rxn<String>();
  final phoneErrMsg = Rxn<String>();
  final referralErrMsg = Rxn<String>();

  final isLoading = false.obs;

  final isLoadingRegisterSosmed = false.obs;

  final IRegisterRepository repoRegister;
  final recommendationPassword = ''.obs;

  RegisterController(this.repoRegister);

  @override
  void onInit() {
    recommendationPassword.value = generatePassword(numberCharPassword: 20);
    getDeviceTokenAndType();
    getPhoneAreaList();
    getTncUrl();
    profileSupport();

    super.onInit();
  }

  Future<void> getTncUrl() async {
    final res = await repoRegister.getProfileSupport();
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        tnc.value = r.termsAndCondition;
        // privacyPolicy.value = r.privacyPolicy;
      },
    );
  }

  Future<void> profileSupport() async {
    final getPrivacyPolicy = await repoRegister.getPrivacyPolicy();
    getPrivacyPolicy.fold(
      (l) => errorSnackbar(l),
      (r) => privacyPolicy.value = r.description,
    );
  }

  Future<void> getDeviceTokenAndType() async {
    // deviceToken = GetStorage().read<String>(PrefKey.deviceToken) ?? '-';
    final box = Hive.box('gic');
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

  Future<void> getPhoneAreaList() async {
    final res = await repoRegister.getPhoneAreaCode();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => phoneAreaList.value = r
          .map(
            (e) => Tuple2(e.dialCode, e.name),
          )
          .toList(),
    );
  }

  Future<void> _storeRegister() async {
    isLoading.value = true;

    final phoneNumber =
        (phoneArea.value.value1 + phoneNumberCtrl.text).removeAllWhitespace;

    final storeRegister = await repoRegister.register(
      email: emailCtrl.text,
      password: passwordCtrl.text,
      phoneNumber: phoneNumber,
      referralEmail: referralEmailCtrl.text,
      deviceToken: deviceToken ?? '-',
      oneSignalPlayerId: oneSignalPlayerId ?? '-',
      deviceType: deviceType ?? '-',
      adjustAdId: adjustAdId,
      adjustIdfa: adjustIdfa,
      adjustGoogleAdId: adjustGoogleAdId,
    );
    isLoading.value = false;

    storeRegister.fold(
      (l) {
        errorSnackbar(l?.message);

        if (l != null) {
          final dataFail = RegisterFailEntity.fromJson(
            Utils.stringToJson(l.dataFail),
          );

          emailErrMsg.value = dataFail.email?.first;
          phoneErrMsg.value = dataFail.phoneNumber?.first;
          referralErrMsg.value = dataFail.referralEmail?.first;
        }
      },
      (r) async {
        final authToken = Get.find<AuthTokenService>();
        authToken.setToken(
          expiresIn: r.expiresIn,
          accessToken: r.accessToken,
          refreshToken: r.refreshToken,
        );

        await UserInfoUtils().updateLocalUserInfo();

        AnalyticsHandler.logEvent(name: 'trc_register');
        AdjustGicConfig.logEvent(
          eventName: 'adj_first_register',
          callbackParameter: {
            'member_id': UserInfoUtils().userMemberId.toString()
          },
          partnerParameters: {
            'member_id_partner': UserInfoUtils().userMemberId.toString()
          },
        );

        Get.offAndToNamed(Routes.emailVerification);
      },
    );
  }

  void doRegister() {
    if (formKey.currentState?.validate() ?? false) {
      _storeRegister();
    }
  }

  void doLogin() {
    Get.offAndToNamed(Routes.login);
  }

  Future<void> doGetFbAccessToken() async {
    showProgressDialog();
    final fbRes = await SosmedLoginHelper.facebookLogin();
    showProgressDialog(show: false);

    fbRes.fold(
      (l) => errorSnackbar(l),
      (r) async {
        accessToken = r;
        providerId = SosmedLoginHelper.facebook;

        await Get.to(() => const SosmedView());
        SosmedLoginHelper.facebookLogout();
      },
    );
  }

  Future<void> doGetGoogleAccessToken() async {
    showProgressDialog();
    final googleRes = await SosmedLoginHelper.googleLogin();
    showProgressDialog(show: false);

    googleRes.fold(
      (l) => errorSnackbar(l),
      (r) async {
        accessToken = r;
        providerId = SosmedLoginHelper.google;

        await Get.to(() => const SosmedView());
        SosmedLoginHelper.googleLogout();
      },
    );
  }

  Future<void> registerSosmed() async {
    if (accessToken == null || providerId == null) {
      errorSnackbar('Something went wrong');
      return;
    }

    if (!(sosmedFormKey.currentState?.validate() ?? false)) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    final phoneNumber =
        (phoneArea.value.value1 + phoneNumberCtrl.text).removeAllWhitespace;

    isLoadingRegisterSosmed.value = true;
    final res = await repoRegister.registerSosmed(
      accessToken: accessToken ?? '-',
      providerId: providerId ?? -1,
      deviceToken: deviceToken ?? '-',
      deviceType: deviceType ?? '-',
      oneSignalPlayerId: oneSignalPlayerId ?? '-',
      phoneNumber: phoneNumber,
      referralEmail: referralEmailCtrl.text,
      adjustAdId: adjustAdId,
      adjustIdfa: adjustIdfa,
      adjustGoogleAdId: adjustGoogleAdId,
    );

    res.fold(
      (fail) {
        errorSnackbar(fail?.message);
        isLoadingRegisterSosmed.value = false;
      },
      (r) async {
        final authToken = Get.find<AuthTokenService>();
        authToken.setToken(
          expiresIn: r.expiresIn,
          accessToken: r.accessToken,
          refreshToken: r.refreshToken,
        );

        final userInfo = UserInfoUtils();
        await userInfo.updateLocalUserInfo();

        AnalyticsHandler.logEvent(name: 'trc_register');
        AdjustGicConfig.logEvent(
          eventName: 'adj_first_register',
          callbackParameter: {
            'member_id': userInfo.userMemberId.toString(),
          },
          partnerParameters: {
            'member_id_partner': userInfo.userMemberId.toString()
          },
        );

        SosmedLoginHelper.logoutAll();

        if (!userInfo.isEmailVerified) {
          Get.offNamedUntil(
            Routes.emailVerification,
            ModalRoute.withName(Routes.main),
          );
          return;
        }

        if (!userInfo.isOtpVerified) {
          Get.offNamedUntil(
            Routes.otpVerification,
            ModalRoute.withName(Routes.main),
          );
          return;
        }

        Get.back();
      },
    );
  }

  void onTapGeneratePassword() {
    passwordCtrl.text = recommendationPassword.value;
    recommendationPassword.value = generatePassword(numberCharPassword: 20);
  }

  /// func generate password
  /// return String
  String generatePassword({
    bool isWithLowercase = true,
    bool isWithUppercase = true,
    bool isWithNumbers = true,
    // bool isWithSpecial = true,
    required int numberCharPassword,
  }) {
    String lowerCaseLetters = "abcdefghijklmnopqrstuvwxyz";
    String upperCaseLetters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    String numbers = "0123456789";
    // String special = "@#=+!£\$%&?[](){}-_";

    String allowedChars = "";

    allowedChars += (isWithLowercase ? lowerCaseLetters : '');
    allowedChars += (isWithUppercase ? upperCaseLetters : '');
    allowedChars += (isWithNumbers ? numbers : '');
    // allowedChars += (isWithSpecial ? special : '');

    if (allowedChars.isEmpty) {
      return '';
    }

    int i = 0;
    String result = "";
    while (i < numberCharPassword) {
      int randomInt = Random.secure().nextInt(allowedChars.length);
      result += allowedChars[randomInt];
      i++;
    }

    return result;
  }
}
