import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/email_verification_controller.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/swipe_to_refresh_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class EmailVerificationView extends GetView<EmailVerificationController> {
  const EmailVerificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SwipeToRefreshWidget(
        onRefresh: () => UserInfoUtils().updateLocalUserInfo(),
        child: Stack(
          children: [
            Center(child: _buildBody()),
            TextButton(
              onPressed: () => Utils.getBackToMain(thenToHome: true),
              child: Text(
                'btnSkip'.tr,
                style: GicTextStyle.h5.copyWith(color: GicColors.black3),
              ),
            ).alignment(Alignment.topRight).marginOnly(top: 42, right: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const DefaultImageAsset(
          asset: Assets.panaIllustStartupLife,
          width: 244,
          height: 244,
        ),
        Text(
          'reg.success.title'.tr,
          textAlign: TextAlign.center,
          style: GicTextStyle.h5.copyWith(color: GicColors.black),
        ).padding(top: 26, bottom: 12, horizontal: 32),
        Text(
          'reg.success.subtitle'.tr,
          textAlign: TextAlign.center,
          style: GicTextStyle.body3.copyWith(color: GicColors.black2),
        ).padding(horizontal: 36),
        Obx(
          () => RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'Email - ',
              style: GicTextStyle.label.copyWith(color: GicColors.black1),
              children: [
                TextSpan(
                  text: controller.email.value,
                  style: GicTextStyle.labelButton,
                ),
              ],
            ),
          ).alignment(Alignment.center).padding(top: 10),
        ),
        _validationResend(),
      ],
    );
  }

  Widget _validationResend() {
    return Obx(
      () {
        if (controller.timer.value == 0) {
          return RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'reg.success.footer'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.black1),
              children: [
                TextSpan(
                  text: ' ${'btnResending'.tr}',
                  style: GicTextStyle.labelButton,
                  recognizer: TapGestureRecognizer()
                    ..onTap = controller.isResending.value
                        ? null
                        : () => controller.onTapResending(),
                ),
              ],
            ),
          ).alignment(Alignment.center).padding(top: 30);
        } else {
          return RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'reg.success.footer'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.black1),
              children: [
                TextSpan(
                  text: ' ${Utils.formatHHMMSS(controller.timer.value)}',
                  style: GicTextStyle.body4.copyWith(color: GicColors.black3),
                ),
              ],
            ),
          ).alignment(Alignment.center).padding(top: 30);
        }
      },
    );
  }
}
