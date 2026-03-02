import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_history_entity.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class HistoryView extends GetView<WalletController> {
  const HistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final refreshHelper = controller.walletJournalHelper;
    return Scaffold(
      appBar: DefaultAppBar(title: 'wallet.historyTitle'.tr),
      body: SmartRefresher(
        key: refreshHelper.globalKey,
        controller: refreshHelper.refreshCtrl,
        enablePullDown: true,
        enablePullUp: true,
        onLoading: () => refreshHelper.loadMore(),
        onRefresh: () => refreshHelper.refresh(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHistoryTitle().padding(
              vertical: 16,
              horizontal: Dimens.horizontalPadding,
            ),
            Obx(
              () => _buildHistory(refreshHelper),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'wallet.historyTitle'.tr,
          style: GicTextStyle.h5,
        ),
        Text(
          'Filter',
          textAlign: TextAlign.right,
          style: GicTextStyle.labelButton.copyWith(
            fontWeight: FontWeight.normal,
          ),
        )
            .padding(vertical: 4)
            .ripple()
            .gestures(onTap: () => controller.showFilter()),
      ],
    );
  }

  Widget _buildHistory(RefreshControllerHelper refreshHelper) {
    if (refreshHelper.isFirstLoad.isTrue) {
      return const SizedBox();
    }

    if (refreshHelper.itemList.isEmpty && refreshHelper.isNotProcessing) {
      return PageBlankView(
        title: 'wallet.history.nothing.title'.tr,
        subTitle: 'wallet.history.nothing.subTitle'.tr,
        imageSvg: Assets.panaIllustMoneyMotivation,
      ).marginOnly(top: 20);
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      itemCount: refreshHelper.itemList.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, index) {
        return _historyDetail(
          item: refreshHelper.itemList[index],
        );
      },
    ).paddingOnly(bottom: 8);
  }

  Widget _historyDetail({
    required WalletHistoryEntity item,
  }) {
    // final isBalanceIn = item.amountType == 'balance_in';
    final amountColor = item.amountType == 'balance_in'
        ? GicColors.green
        : item.amountType == 'balance_out'
            ? GicColors.red
            : GicColors.black3;

    return Column(
      children: [
        Row(
          children: [
            Text(
              item.action,
              style: GicTextStyle.h6,
            ),
            const Spacer(),
            Text(
              item.dateTime.toDefaultFormat(),
              style: GicTextStyle.label.copyWith(color: GicColors.black2),
            ),
          ],
        ).padding(bottom: 3.h),
        Row(
          children: [
            Text(
              item.description,
              style: GicTextStyle.label.copyWith(color: GicColors.black2),
            ),
            const Spacer(),
            Text(
              item.amount,
              style: GicTextStyle.label.copyWith(
                // color: isBalanceIn ? GicColors.green : GicColors.red,
                color: amountColor,
              ),
            ),
          ],
        ),
        Visibility(
          visible: item.status != 2,
          child: Row(
            children: [
              Text(
                "Status".tr,
                style: GicTextStyle.label.copyWith(color: GicColors.black2),
              ),
              const Spacer(),
              Text(
                item.statusValue,
                style: GicTextStyle.label.copyWith(
                  color: statusColor(item.status),
                ),
              ),
            ],
          ),
        ),
      ],
    )
        .padding(
          vertical: 8.h,
          horizontal: Dimens.horizontalPadding,
        )
        .ripple()
        .gestures(
          onTap: () => controller.openTransactionDetail(item.id),
        );
  }

  Color statusColor(int statusId) {
    switch (statusId) {
      case 1:
        return GicColors.orange2;
      case 2:
        return GicColors.black;
      default:
        return GicColors.red;
    }
  }
}
