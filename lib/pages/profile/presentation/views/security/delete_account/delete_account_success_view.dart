import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class DeleteAccountSuccessView extends StatelessWidget {
  const DeleteAccountSuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'profile.security.deleteAccount.success.appBar'.tr,
        hideBackButton: true,
      ),
      body: PageBlankView(
        imageSvg: Assets.panaIllustBeforeDawn,
        title: 'profile.security.deleteAccount.success'.tr,
        subTitle: '',
      ).center(),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'label.back'.tr,
        onTap: () => Get.back(),
      ),
    );
  }
}
