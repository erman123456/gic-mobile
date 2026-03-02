import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follow_master_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class FollowSuccessView extends GetView<FollowMasterController> {
  const FollowSuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: _buildBody().center(),
        bottomNavigationBar: DefaultSubmitButton(
          onTap: () => Get.until(
            ModalRoute.withName(
              SocialTradeRoutes.detailMaster(controller.masterId),
            ),
          ),
          label: 'socialTrade.backToMaster'.tr,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return PageBlankView(
      title: 'socialTrade.followSuccess'.tr,
      subTitle: 'socialTrade.followSuccess.body'.tr,
      imageSvg: Assets.panaIllustStatistics,
    );
  }
}
