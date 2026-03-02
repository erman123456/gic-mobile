import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/register/bindings/otp_verification_binding.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/otp_verification_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/empty_app_bar.dart';
import 'package:gic_mobile/shared/widget/pin_field.dart';
import 'package:gic_mobile/shared/widget/searchable_select.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EmptyAppBar(),
      body: Obx(() {
        if (controller.isPhoneChange.value) {
          return _buildChangeNumberSection();
        }

        return SingleChildScrollView(child: _buildBody());
      }).padding(
        horizontal: Dimens.horizontalPadding,
        vertical: Dimens.verticalPadding,
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'reg.otp.section1'.tr,
          style: GicTextStyle.h4.copyWith(
            color: GicColors.black1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'reg.otp.section2'.tr,
          style: GicTextStyle.label.copyWith(
            color: GicColors.black2,
          ),
        ),
        Row(
          children: [
            Text(
              // ignore: prefer_interpolation_to_compose_strings
              'reg.otp.section3'.tr + ' - ',
              style: GicTextStyle.label.copyWith(color: GicColors.black),
            ),
            Text(
              controller.phoneNumber.value,
              style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => controller.changeNumber(),
              child: Text(
                'reg.otp.wrongPhoneNumber'.tr,
              ),
            ),
          ],
        ).padding(top: 9, bottom: 21),
        PinField(
          controllerName: controller.otpCtrl,
          isObscure: false,
          activeColor: GicColors.black,
          onComplete: (value) => controller.verifyOtp(value),
        ),
        _validationResend(),
        const SizedBox(height: 32),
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
                    'method': controller.isSmsMethod.isTrue ? 'Whatsapp' : 'SMS'
                  },
                ),
                style: const TextStyle(
                  color: GicColors.orange1,
                  fontWeight: FontWeight.bold,
                ),
              ).padding(horizontal: 12, vertical: 4).ripple().gestures(
                  onTap: () {
                controller.isSmsMethod.toggle();
                successSnackbar('reg.otp.changeMethod'.tr);
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _validationResend() {
    // make sure controller is loaded
    if (!Get.isRegistered<OtpVerificationController>()) {
      OtpVerificationBinding().dependencies();
    }

    return Obx(
      () {
        if (controller.timer.value == 0) {
          return RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'reg.otp.section4'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.black),
              children: [
                TextSpan(
                  text: ' ${'btnResending'.tr}',
                  style: GicTextStyle.labelButton,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => controller.onTapResendingOTP(),
                ),
              ],
            ),
          ).alignment(Alignment.center).padding(top: 48);
        } else {
          return RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'reg.otp.section4'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.black),
              children: [
                TextSpan(
                  text: ' ${Utils.formatHHMMSS(controller.timer.value)}',
                  style: GicTextStyle.body4.copyWith(color: GicColors.black3),
                ),
              ],
            ),
          ).alignment(Alignment.center).padding(top: 48);
        }
      },
    );
  }

  Widget _buildChangeNumberSection() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'reg.otp.phone.title'.tr,
          style: GicTextStyle.h4.copyWith(color: GicColors.black1),
        ),
        const SizedBox(height: 8),
        Text(
          'reg.otp.phone.subtitle'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).marginOnly(bottom: 16),
        Obx(() {
          final searchSelect = SearchableSelect<String>(
            titleText: 'auth.signUp.codeArea'.tr,
            activeItem: controller.phoneArea.value,
            items: controller.phoneAreaList,
            btnSelectText: 'btnSelect'.tr,
            onResult: (res) => controller.phoneArea.value = res,
          );

          return DefaultTextFormField(
            autofocus: true,
            labelText: 'form.phoneLabel'.tr,
            hintText: 'form.phoneHint'.tr,
            controller: controller.phoneNumberCtrl,
            errorText: controller.phoneErrMsg.value,
            showAsterisk: false,
            onChanged: (_) => controller.phoneErrMsg.value = null,
            validator: (value) => FormUtils.phoneValidation(value),
            inputType: TextInputType.phone,
            inputFormatters: [FormUtils.phoneNumberFormatter],
            prefix: Text(
              controller.phoneArea.value.value1,
              style: const TextStyle(fontWeight: FontWeight.bold),
            )
                .padding(right: 8)
                .gestures(onTap: () => Get.to(() => searchSelect)),
          );
        }),
        const SizedBox(height: 21),
        ElevatedButton(
          onPressed: () => controller.setNewPhoneNumber(),
          child: Text('btnNext'.tr),
        ).width(double.infinity),
      ],
    );
  }
}
