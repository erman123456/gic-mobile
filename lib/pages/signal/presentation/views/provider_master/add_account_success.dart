import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';

class AddAccountSuccess extends StatelessWidget {
  final String providerId;

  const AddAccountSuccess({required this.providerId, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return TaskSuccessView(
      appBarTitle: 'Signal Provider',
      iconPath: Assets.panaIllustFinanceApp,
      isPngImage: true,
      text1: 'signal.provider.success.title'.tr,
      text2: 'signal.provider.success.subTitle'.tr,
      textColor2: GicColors.black1,
      textButton: 'btnCreateSignal'.tr,
      onTapButton: () {
        Get.back();
        SignalRoutes.goToCreateSignal(providerId);
      },
    );
  }
}
