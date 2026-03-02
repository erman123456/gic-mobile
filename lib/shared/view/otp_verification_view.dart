import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/verify_otp_data_fail_entity.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:quiver/async.dart';
import 'package:styled_widget/styled_widget.dart';

class OtpVerificationView extends GetView<_OtpVerificationController> {
  final String appBarTitle;

  final Future<int> Function() onTapSendEmail;
  final Future<int> Function() onTapSendSms;
  final Future<int> Function() onTapSendWa;

  final Future<String?> Function(String email, String sms) onTapVerify;
  final String? btnVerifyLabel;
  final Color? btnVerifyColor;

  OtpVerificationView({
    Key? key,
    required this.appBarTitle,
    required this.onTapSendEmail,
    required this.onTapSendSms,
    required this.onTapSendWa,
    required this.onTapVerify,
    this.btnVerifyLabel,
    this.btnVerifyColor,
  }) : super(key: key) {
    Get.put(_OtpVerificationController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: appBarTitle),
      body: _buildBody().padding(all: 16).safeArea(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: btnVerifyLabel ?? 'btnVerify'.tr,
          btnColor: btnVerifyColor,
          isLoading: controller.isLoadingSubmit.value,
          onTap: () async {
            final formValid =
                controller.formKey.currentState?.validate() ?? false;

            if (!formValid) {
              errorSnackbar('form.error.notAllFilled'.tr);
              return;
            }

            controller.isLoadingSubmit.value = true;
            final res = await onTapVerify(
              controller.emailVerificationCtrl.text,
              controller.smsVerificationCtrl.text,
            );
            controller.isLoadingSubmit.value = false;

            if (res != null) {
              final dataFail = VerifyOtpDataFailEntity.fromJson(
                Utils.stringToJson(res),
              );

              controller.emailVerificationErrMsg.value =
                  dataFail.emailOtpCode?.first;
              controller.smsVerificationErrMsg.value =
                  dataFail.smsOtpCode?.first;
            }
          },
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Form(
      key: controller.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'fundTransfer.verification.description'.tr,
            style: GicTextStyle.label,
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(
                () => _textInput(
                  labelText: 'form.fundTransfer.emailVerification.Label'.tr,
                  hintText: 'form.fundTransfer.emailVerification.Hint'.tr,
                  helperText:
                      'form.fundTransfer.emailVerification.Helper'.trParams({
                    'email': UserInfoUtils().email ?? '',
                  }),
                  errorText: controller.emailVerificationErrMsg.value,
                  controller: controller.emailVerificationCtrl,
                ),
              ).expanded(),
              const SizedBox(width: 8),
              Obx(() {
                final value = controller.emailTimerValue.value;
                final timerActive = value > 0;
                return DefaultButton(
                  label: timerActive ? '$value' : 'btnSendCode'.tr,
                  isDisabled: timerActive || controller.isLoadingEmail.value,
                  onPressed: timerActive
                      ? null
                      : () async {
                          if (!timerActive) {
                            controller.isLoadingEmail.value = true;
                            controller.emailTimerValue.value =
                                await onTapSendEmail();
                            controller.isLoadingEmail.value = false;
                            controller.startEmailTimer();
                          }
                        },
                );
              }),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(
                () => _textInput(
                  labelText: 'form.fundTransfer.otpVerification.Label'.tr,
                  hintText: 'form.fundTransfer.otpVerification.Hint'.tr,
                  helperText:
                      'form.fundTransfer.otpVerification.Helper'.trParams({
                    'phone': UserInfoUtils().phone ?? '',
                  }),
                  errorText: controller.smsVerificationErrMsg.value,
                  controller: controller.smsVerificationCtrl,
                ),
              ).expanded(),
              const SizedBox(width: 8),
              Obx(() {
                final value = controller.smsTimerValue.value;
                final timerActive = value > 0;
                return DefaultButton(
                  label: timerActive ? '$value' : 'btnSendCode'.tr,
                  isDisabled: timerActive || controller.isLoadingPhone.value,
                  onPressed: timerActive
                      ? null
                      : () async {
                          if (!timerActive) {
                            controller.isLoadingPhone.value = true;
                            controller.smsTimerValue.value =
                                controller.isSmsMethod.isTrue
                                    ? await onTapSendSms()
                                    : await onTapSendWa();
                            controller.isLoadingPhone.value = false;
                            controller.startSmsTimer();
                          }
                        },
                );
              }),
            ],
          ),
          const SizedBox(height: 16),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'withdraw.verification.otpChangeMethod'.trParams({
                    'method': controller.isSmsMethod.isTrue ? 'SMS' : 'Whatsapp'
                  }),
                ),
                Text(
                  'withdraw.verification.otpBtnChangeMethod'.trParams(
                    {
                      'method':
                          controller.isSmsMethod.isTrue ? 'Whatsapp' : 'SMS'
                    },
                  ),
                  style: const TextStyle(color: GicColors.orange1),
                )
                    .padding(horizontal: 12, vertical: 4)
                    .ripple()
                    .gestures(onTap: () => controller.isSmsMethod.toggle()),
              ],
            ),
          ).padding(all: 16),
        ],
      ),
    );
  }

  Widget _textInput({
    required String labelText,
    required String hintText,
    required String helperText,
    required String? errorText,
    required TextEditingController controller,
  }) {
    return DefaultTextFormField(
      labelText: labelText,
      hintText: hintText,
      helperText: helperText,
      helperStyle: GicTextStyle.label.copyWith(color: GicColors.black2),
      helperMaxLines: 2,
      showAsterisk: false,
      errorText: errorText,
      controller: controller,
      validator: (value) => FormUtils.requiredValidation(value),
      inputType: TextInputType.number,
      maxLength: 6,
      counterText: '',
    );
  }
}

class _OtpVerificationController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailVerificationCtrl = TextEditingController();
  final smsVerificationCtrl = TextEditingController();

  final emailVerificationErrMsg = Rxn<String>();
  final smsVerificationErrMsg = Rxn<String>();

  final smsTimerValue = 0.obs;
  final emailTimerValue = 0.obs;

  final isSmsMethod = false.obs;

  final isLoadingSubmit = false.obs;
  final amountErr = Rxn();

  final isLoadingEmail = false.obs;
  final isLoadingPhone = false.obs;

  // Timer? emailTimer;
  // Timer? smsTimer;

  // @override
  // void dispose() {
  //   emailTimer?.cancel();
  //   smsTimer?.cancel();
  //
  //   super.dispose();
  // }

  void startEmailTimer() {
    CountdownTimer(const Duration(seconds: 60), const Duration(seconds: 1))
        .listen((event) => emailTimerValue.value = event.remaining.inSeconds);
    // emailTimer = Timer.periodic(
    //   oneSec,
    //   (Timer t) {
    //     if (emailTimerValue.value <= 0) {
    //       t.cancel();
    //     } else {
    //       emailTimerValue.value--;
    //     }
    //   },
    // );
  }

  void startSmsTimer() {
    CountdownTimer(const Duration(seconds: 60), const Duration(seconds: 1))
        .listen((event) => smsTimerValue.value = event.remaining.inSeconds);
    // const oneSec = Duration(seconds: 1);
    // smsTimer = Timer.periodic(
    //   oneSec,
    //   (Timer t) {
    //     if (smsTimerValue.value <= 0) {
    //       t.cancel();
    //     } else {
    //       smsTimerValue.value--;
    //     }
    //   },
    // );
  }
}
