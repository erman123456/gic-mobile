import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class AccountCreateSuccess extends StatelessWidget {
  final String accountNumber;

  const AccountCreateSuccess({
    Key? key,
    required this.accountNumber,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: 'gicTrade.ecn.form.title'.tr,
          hideBackButton: true,
        ),
        body: _buildBody(),
        bottomNavigationBar: DefaultSubmitButton(
          label: 'label.depositBalance'.tr,
          onTap: () =>
              GicTradeRoutes.goToEcnFundTransfer(accNumber: accountNumber),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const DefaultImageAsset(
          asset: Assets.panaIllustMoneyIncome,
        ),
        const SizedBox(height: 16),
        Text(
          'signal.provider.success.title'.tr,
          style: GicTextStyle.h6,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          'gicTrade.ecn.createSuccess.body'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          'gicTrade.ecn.createSuccess.body2'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
          textAlign: TextAlign.center,
        ),
      ],
    ).padding(horizontal: 21);
  }
}
