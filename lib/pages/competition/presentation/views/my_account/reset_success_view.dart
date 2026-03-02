import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

class ResetSuccessView extends GetView<ResetSuccessView> {
  const ResetSuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: DefaultAppBar(title: 'Reset Equity'.tr, hideBackButton: true),
        body: Center(
          child: PageBlankView(
            imageSvg: Assets.panaIllustRefund,
            title: 'competition.resetEquitySuccess.title'.tr,
            subTitle: 'competition.resetEquitySuccess.subtitle'.tr,
          ),
        ),
        bottomNavigationBar: DefaultSubmitButton(
          label: 'competition.backToCompetition'.tr,
          onTap: () => Get.back(),
        ),
      ),
    );
  }
}
