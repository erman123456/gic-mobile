import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/adjust_config.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/register/data/register_repository.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class OtpVerificationController extends GetxController {
  final otpCtrl = TextEditingController();

  final timer = 0.obs;
  final phoneNumber = ''.obs;

  final phoneErrMsg = Rxn<String>();
  final isPhoneChange = false.obs;
  final phoneNumberCtrl = TextEditingController();
  final phoneAreaList = <Tuple2<String, String>>[].obs;
  final phoneArea = const Tuple2("+62", "Indonesia").obs;

  final isSmsMethod = false.obs;

  final IRegisterRepository registerRepo;

  OtpVerificationController({
    required this.registerRepo,
  });

  @override
  void onInit() {
    final box = Hive.box('gic');
    phoneNumber.value =  box.get(PrefKey.userPhone) ?? '';

    onTapResendingOTP();
    getPhoneAreaList();

    super.onInit();
  }

  Future<void> getPhoneAreaList() async {
    final res = await registerRepo.getPhoneAreaCode();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => phoneAreaList.value =
          r.map((e) => Tuple2(e.dialCode, e.name)).toList(),
    );
  }

  Future<void> verifyOtp(String otpValue) async {
    // dismiss keyboard
    final ctx = Get.context;
    if (ctx != null) {
      FocusScope.of(ctx).unfocus();
    }

    AnalyticsHandler.logEvent(name: 'trc_register_otp');
    AdjustGicConfig.logEvent(eventName: 'adj_otp');

    final verifyOtp = await registerRepo.verifyOtp(otpCode: otpValue);
    verifyOtp.fold(
      (l) {
        errorSnackbar(l);
        otpCtrl.text = '';
      },
      (r) async {
        await UserInfoUtils().updateLocalUserInfo();
        Utils.getBackToMain(thenToHome: true);
      },
    );
  }

  void startTimer() {
    timer.value = 60;

    const oneSec = Duration(seconds: 1);
    Timer.periodic(
      oneSec,
      (Timer t) {
        if (timer.value == 0) {
          t.cancel();
        } else {
          timer.value--;
        }
      },
    );
  }

  Future<void> onTapResendingOTP() async {
    // type 1 = WA, type 2 = SMS
    final res = await registerRepo.sendOtp(
      phoneNumber: phoneNumber.value,
      otpType: isSmsMethod.isTrue ? 2 : 1,
    );
    res.fold(
      (l) => errorSnackbar(l),
      (r) => successSnackbar('reg.otp.onSendOtp'.trParams({
        'method': isSmsMethod.isTrue ? 'SMS' : 'Whatsapp',
      })),
    );
    startTimer();
  }

  void changeNumber() {
    isPhoneChange.toggle();
    timer.value = 0;

    final mainPhoneNumber = phoneNumber.substring(3, phoneNumber.value.length);
    phoneNumberCtrl.text = FormUtils.phoneNumberFormatter.magicMask
        .getMaskedString(mainPhoneNumber);
  }

  Future<void> setNewPhoneNumber() async {
    isPhoneChange.toggle();
    final phoneNumberRemoveFormatted =
        (phoneArea.value.value1 + phoneNumberCtrl.text).removeAllWhitespace;

    phoneNumber.value = phoneNumberRemoveFormatted;
    onTapResendingOTP();
  }
}
