import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/empty_app_bar.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

class ResetPasswordSuccessView extends StatelessWidget {
  final String email;

  const ResetPasswordSuccessView({
    Key? key,
    required this.email,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EmptyAppBar(),
      body: _buildBody(),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'error.backToHomeBtn'.tr,
        onTap: () => Utils.getBackToMain(thenToHome: true),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const DefaultImageAsset(
          asset: Assets.panaIllustStartupLife,
          width: 244,
        ),
        const SizedBox(height: 12),
        Text(
          'auth.resetPass.title'.tr,
          textAlign: TextAlign.center,
          style: GicTextStyle.h5.copyWith(color: GicColors.black),
        ),
        const SizedBox(height: 12),
        Text(
          'auth.resetPass.body'.tr,
          textAlign: TextAlign.center,
          style: GicTextStyle.body3.copyWith(color: GicColors.black2),
        ),
        const SizedBox(height: 24),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Email - ',
            style: GicTextStyle.label.copyWith(color: GicColors.black1),
            children: [
              TextSpan(
                text: email,
                style: GicTextStyle.labelButton,
              ),
            ],
          ),
        ),
      ],
    ).padding(horizontal: 48);
  }
}
