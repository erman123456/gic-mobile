import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/ecn_feature_entity.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/request_ecn_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:styled_widget/styled_widget.dart';

class EcnFeatureView extends GetView<RequestEcnController> {
  const EcnFeatureView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.ecn.request.detail.title'.tr),
      body: _buildBody().scrollable(),
      bottomNavigationBar: Obx(
        () {
          final canCreateAcc =
              (controller.ecnFeature.value?.isCanCreate ?? false);
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GicOutlineButton(
                label: 'label.depositBalance'.tr,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                paddingVertical: 10,
                onTap: () => controller.onTapDeposit(),
              ).width(double.infinity).padding(horizontal: 21),
              const SizedBox(height: 8),
              Visibility(
                visible: !canCreateAcc,
                child: Text(
                  '*${'label.yourBalanceInsufficientWithIso'.trParams({
                        'iso': 'GICT'
                      })}',
                  style: GicTextStyle.caption2.copyWith(color: GicColors.red),
                ).alignment(Alignment.centerLeft).padding(horizontal: 21),
              ),
              DefaultSubmitButton(
                label: 'btnSelect'.tr,
                onTap: canCreateAcc
                    ? () => GicTradeRoutes.goToEcnRequestForm(
                          idParentType: controller.idParentType,
                          idChildType: controller.idChildType,
                        )
                    : null,
                noPadding: false,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Obx(() {
          final ecnData = controller.ecnFeature.value;
          if (ecnData == null) {
            return const CircularProgressIndicator().center();
          }

          final canCreateAcc =
              (controller.ecnFeature.value?.isCanCreate ?? false);

          return Column(
            children: [
              _buildEcnDetailCard(ecnData),
              const SizedBox(height: 8),
              Visibility(
                visible: !canCreateAcc,
                child: Text(
                  'gicTrade.ecn.minimumBalance'.trParams({
                    'amount': controller.ecnFeature.value?.minimumDeposit ?? ''
                  }),
                  style: GicTextStyle.label,
                  textAlign: TextAlign.center,
                )
                    .padding(horizontal: 21, vertical: 6)
                    .decorated(
                      color: GicColors.red.withOpacity(.1),
                      borderRadius: BorderRadius.circular(4),
                    )
                    .padding(horizontal: 16),
              )
            ],
          );
        }).padding(all: 16),
      ],
    );
  }

  Widget _buildEcnDetailCard(EcnFeatureEntity ecnData) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'ECN',
          style: GicTextStyle.body2.copyWith(color: Colors.white),
        ).center().padding(vertical: 16).backgroundColor(GicColors.orange1),
        const SizedBox(height: 8),
        ListView.separated(
          shrinkWrap: true,
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          itemCount: listEcnDetailItem(ecnData).length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (_, i) => listEcnDetailItem(ecnData)[i],
        ),
        Text(
          'gicTrade.ecn.seeAllSpread'.tr,
          style: GicTextStyle.body5.copyWith(
            color: GicColors.orange1,
            decoration: TextDecoration.underline,
          ),
        ).padding(horizontal: 16, vertical: 8).center().ripple().gestures(
              onTap: () => GicTradeRoutes.goToEcnSpreadList(
                idParentType: controller.idParentType,
                idChildType: controller.idChildType,
              ),
            ),
        const SizedBox(height: 8),
      ],
    )
        .decorated(
            border: Border.all(width: 2, color: GicColors.orange1),
            borderRadius: BorderRadius.circular(4))
        .clipRRect(all: 4);
  }

  List<Widget> listEcnDetailItem(EcnFeatureEntity ecnData) => [
        Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Leverage'.tr,
              style: GicTextStyle.body5.copyWith(color: GicColors.black3),
            ).expanded(flex: 1),
            const SizedBox(width: 16),
            ListView.separated(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: ecnData.leverage.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (_, i) {
                return Text(
                  ecnData.leverage[i].name,
                  style: GicTextStyle.body4.copyWith(
                      color: i >= (ecnData.leverage.length - 1)
                          ? GicColors.orange1
                          : null),
                );
              },
            ).expanded(flex: 1),
          ],
        ),
        _buildEcnDetailItem(
          title: 'Fee & Commission'.tr,
          body: ecnData.feeAndCommission,
          bodyTextColor: GicColors.green,
        ),
        _buildEcnDetailItem(
          title: 'Swap'.tr,
          body: ecnData.swap,
          bodyTextColor: GicColors.green,
        ),
        _buildEcnDetailItem(
          title: 'Minimum Lot Size'.tr,
          body: ecnData.minimumLotSize,
        ),
        _buildEcnDetailItem(
          title: 'Maximum Lot Size'.tr,
          body: ecnData.maximumLotSize,
        ),
        _buildEcnDetailItem(
          title: 'Order Execution'.tr,
          body: ecnData.orderExecution,
        ),
        _buildEcnDetailItem(
          title: 'Minimum Deposit'.tr,
          body: ecnData.minimumDeposit,
          bodyTextColor: GicColors.orange1,
        ),
        _buildEcnDetailItem(
          title: 'Hedged Margin'.tr,
          body: ecnData.hedgedMarginPercentage,
        ),
        _buildEcnDetailItem(
          title: 'Margin Call'.tr,
          body: ecnData.marginCallPercentage,
        ),
        _buildEcnDetailItem(
          title: 'Stop Out'.tr,
          body: ecnData.stopOutPercentage,
        ),
        _buildEcnDetailItem(
          title: 'Negative Balance Protection'.tr,
          body: ecnData.negativeBalanceProtection,
          bodyTextColor: GicColors.green,
        ),
      ];

  Widget _buildEcnDetailItem({
    required String title,
    required String? body,
    Color? bodyTextColor,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(title, style: GicTextStyle.body5.copyWith(color: GicColors.black3))
            .expanded(flex: 1),
        const SizedBox(width: 16),
        Text(body ?? '',
                style: GicTextStyle.body4.copyWith(color: bodyTextColor))
            .expanded(flex: 1),
      ],
    );
  }
}
