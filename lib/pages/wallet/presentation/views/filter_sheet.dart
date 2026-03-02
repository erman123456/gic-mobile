import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_journal_entity.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:styled_widget/styled_widget.dart';

class FilterSheet extends GetView<WalletController> {
  const FilterSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildContent().parent(_buildCard);
  }

  Widget _buildCard({required Widget child}) {
    const radius = Radius.circular(10);
    const cardBorder = BorderRadius.only(topLeft: radius, topRight: radius);

    return Styled.widget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 4, width: 30)
              .decorated(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              )
              .alignment(Alignment.topCenter)
              .padding(top: 8),
          child.padding(
            horizontal: Dimens.horizontalPadding,
            vertical: 12,
          ),
        ],
      ),
    ).decorated(
      color: Colors.white,
      borderRadius: cardBorder,
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Filter',
          style: GicTextStyle.h5,
          textAlign: TextAlign.start,
        ),
        const SizedBox(height: 8),
        ..._buildType(),
        _buildDate(),
        const SizedBox(height: 16),
        ..._buildStatus(),
        const SizedBox(height: 16),
        _buildAction(),
      ],
    ).padding(top: 12);
  }

  List<Widget> _buildType() {
    return [
      Text(
        'Method',
        style: GicTextStyle.label.copyWith(color: GicColors.black2),
      ),
      const SizedBox(height: 4),
      Wrap(
        runSpacing: 8.w,
        spacing: 8.w,
        children: [
          _filterButton<WalletTxType>(
            label: 'wallet.filterAll'.tr,
            type: WalletTxType.all,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Deposit',
            type: WalletTxType.deposit,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Withdraw',
            type: WalletTxType.withdraw,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Transfer',
            type: WalletTxType.transfer,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Fund Transfer',
            type: WalletTxType.fundTransfer,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Exchange',
            type: WalletTxType.exchange,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Voucher',
            type: WalletTxType.voucher,
            ctrlObs: controller.filterCurrentTxType,
          ),
          _filterButton<WalletTxType>(
            label: 'Social Trade',
            type: WalletTxType.socialTrade,
            ctrlObs: controller.filterCurrentTxType,
          ),
        ],
      ).padding(vertical: 8),
    ];
  }

  Widget _filterButton<T>({
    required T type,
    required Rx<T> ctrlObs,
    required String label,
  }) {
    return Obx(
      () => GicOutlineButton(
        label: label,
        primaryColor:
            ctrlObs.value == type ? GicColors.orange1 : GicColors.black3,
        paddingVertical: 8.h,
        onTap: () => ctrlObs.value = type,
      ),
    );
  }

  Widget _buildDate() {
    return TextField(
      readOnly: true,
      controller: controller.filterDateText,
      decoration: InputDecoration(
        labelText: 'wallet.filterDateRange'.tr,
        hintText: '-',
        suffixIconConstraints:
            const BoxConstraints(maxWidth: 24, maxHeight: 24),
        suffixIcon: SvgPicture.asset(
          Assets.lIconlyCalendar,
          colorFilter: const ColorFilter.mode(GicColors.iconlyFormColor, BlendMode.srcIn),
        ),
      ),
      onTap: () => controller.showFilterDatePicker(),
    );
  }

  List<Widget> _buildStatus() {
    return [
      Text(
        'Status',
        style: GicTextStyle.label.copyWith(color: GicColors.black2),
      ),
      const SizedBox(height: 4),
      Wrap(
        runSpacing: 8.w,
        spacing: 8.w,
        children: [
          _filterButton<WalletTxStatus>(
            label: 'wallet.filterAll'.tr,
            type: WalletTxStatus.all,
            ctrlObs: controller.filterCurrentTxStatus,
          ),
          _filterButton<WalletTxStatus>(
            label: 'Done',
            type: WalletTxStatus.done,
            ctrlObs: controller.filterCurrentTxStatus,
          ),
          _filterButton<WalletTxStatus>(
            label: 'Pending',
            type: WalletTxStatus.pending,
            ctrlObs: controller.filterCurrentTxStatus,
          ),
          _filterButton<WalletTxStatus>(
            label: 'Canceled',
            type: WalletTxStatus.rejected,
            ctrlObs: controller.filterCurrentTxStatus,
          ),
        ],
      ).padding(vertical: 8),
    ];
  }

  Widget _buildAction() {
    return Row(
      children: [
        Expanded(
          child: TextButton(
              onPressed: () {
                controller.resetFilter();
                controller.onFilterApply();
              },
              child: Text('wallet.filterReset'.tr)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: () => controller.onFilterApply(),
            child: Text('wallet.filterApply'.tr),
          ),
        ),
      ],
    );
  }
}
