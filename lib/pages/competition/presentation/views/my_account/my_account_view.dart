import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/my_account_controller.dart';
import 'package:gic_mobile/pages/competition/presentation/views/my_account/user_card_id.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

import 'tab_content/history_trade_section.dart';
import 'tab_content/open_position_section.dart';

class MyAccountView extends GetView<MyAccountController> {
  const MyAccountView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'competition.myAcc.appbar'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () => controller.loadData(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader().padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 16),
          _buildTabDetail().height(.8.sh),
        ],
      ).padding(vertical: Dimens.verticalPadding).scrollable(),
    );
  }

  Widget _buildHeader() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('competition.myAcc.statistics'.tr, style: GicTextStyle.h6),
        const SizedBox(height: 8),
        Obx(() {
          final dataValue = controller.userData.value;
          final tradeUserValue = controller.tradeAccountDetail.value;
          if (dataValue == null || tradeUserValue == null) {
            return DefaultShimmer(height: 224, width: 1.sw);
          }

          return UserCardId(
            data: dataValue,
            tradeUserData: tradeUserValue,
          );
        }),
        const SizedBox(height: 16),
        Obx(() {
          final dataValue = controller.userData.value;
          if (dataValue == null) {
            return DefaultShimmer(height: 48, width: 1.sw);
          }

          return DefaultSubmitButton(
            label: 'Reset Equity',
            noPadding: true,
            onTap: dataValue.isCanReset ? () => controller.onTapReset() : null,
          );
        }),
      ],
    );
  }

  Widget _buildTabDetail() {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: TabBar(
            tabs: [
              Tab(text: 'gictrade.openPosition'.tr),
              Tab(text: 'wallet.historyTitle'.tr),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            OpenPositionSection(),
            HistoryTradeSection(),
          ],
        ),
      ),
    );
  }
}
