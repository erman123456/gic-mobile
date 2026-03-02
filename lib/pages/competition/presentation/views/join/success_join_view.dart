import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

class SuccessJoinView extends StatelessWidget {
  const SuccessJoinView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: 'competition.join.title'.tr,
          hideBackButton: true,
        ),
        body: Center(
          child: PageBlankView(
            title: 'competition.join.success.title'.tr,
            subTitle: 'competition.join.success.subtitle'.tr,
            imageSvg: Assets.panaIllustCompleted,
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
