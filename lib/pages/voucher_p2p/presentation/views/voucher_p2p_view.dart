import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/voucher_p2p/presentation/controllers/voucher_p2p_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class VoucherP2pView extends GetView<VoucherP2pController> {
  const VoucherP2pView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Voucher P2P'.tr),
      body: SingleChildScrollView(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'voucherP2p.redeem.title'.tr,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ),
        SizedBox(height: 12.h),
        Form(
          key: controller.redeemFormKey,
          child: Obx(
            () => DefaultTextFormField(
              labelText: 'voucherP2p.redeem.input.label'.tr,
              controller: controller.redeemCtrl,
              errorText: controller.redeemErrorMessage.value,
              showAsterisk: false,
            ),
          ),
        ),
        Obx(
          () => DefaultSubmitButton(
            label: 'voucherP2p.redeem.btnRedeem'.tr,
            noPadding: true,
            onTap: () => controller.doRedeemVoucher(),
            isLoading: controller.isLoading.value,
          ),
        ),
        SizedBox(height: 48.h),
        _history(),
      ],
    ).padding(
      horizontal: Dimens.horizontalPadding.w,
      vertical: Dimens.verticalPadding.h,
    );
  }

  Widget _history() {
    final refreshHelper = controller.historyHelper;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _historyItem('label.date'.tr, useWhiteText: true),
            _historyItem('Voucher'.tr, useWhiteText: true),
            _historyItem('label.amount'.tr, useWhiteText: true),
            _historyItem('Status'.tr, useWhiteText: true),
          ],
        )
            .padding(vertical: 4.h)
            .backgroundColor(GicColors.blue2)
            .clipRRect(all: 5),
        SmartRefresher(
          key: refreshHelper.globalKey,
          controller: refreshHelper.refreshCtrl,
          enablePullDown: true,
          enablePullUp: true,
          onLoading: () => refreshHelper.loadMore(),
          onRefresh: () => refreshHelper.refresh(),
          child: Obx(
            () {
              if (refreshHelper.isFirstLoad.value) {
                return const SizedBox();
              }

              if (refreshHelper.isListEmpty && refreshHelper.isNotProcessing) {
                return Center(
                  child: PageBlankView(
                    width: 200,
                    height: 200,
                    title: 'openTrade.nothing.title'.tr,
                    imageSvg: Assets.panaIllustNoData,
                  ),
                );
              }

              return ListView.separated(
                itemCount: refreshHelper.itemList.length,
                separatorBuilder: (_, __) => Divider(height: 1.h),
                itemBuilder: (_, i) {
                  final currItem = refreshHelper.itemList[i];

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _historyItem(Jiffy(currItem.redeemedAt).yMMMd),
                      _historyItem(currItem.voucherCode),
                      _historyItem(currItem.amount.toString()),
                      _historyItem(currItem.status),
                    ],
                  );
                },
              );
            },
          ),
        ).height(300.h).padding(top: 2.h),
      ],
    );
  }

  Widget _historyItem(String title, {bool useWhiteText = false}) {
    return Expanded(
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: GicTextStyle.label.copyWith(
          color: useWhiteText ? Colors.white : null,
        ),
      ).padding(vertical: 4.h),
    );
  }
}
