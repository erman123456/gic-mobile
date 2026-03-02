import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_provider_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_update_fee_confirmation_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderUpdateFeeConfirmationView
    extends GetView<ProviderUpdateFeeConfirmationController> {
  const ProviderUpdateFeeConfirmationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.totalFeeTitle'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => controller.isLoading.value
            ? const CircularProgressIndicator().center()
            : bottomNavigation(),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final data = controller.changeFeeProvider.value;

      if (data == null) {
        errorSnackbar("error getting data");
        return const SizedBox();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _subscribePeriod(data),
          const SizedBox(height: 30),
          _priceItem(
            item: 'label.signal.subscribeFee'.tr,
            value: "${data.subscriberCharge} GICT",
          ),
          const SizedBox(height: 6),
          Obx(
            () {
              if (controller.guideInfoSignalBilling.value == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return Html(data: controller.guideInfoSignalBilling.value);
            },
          ),
          const Spacer(),
          _totalItem(
            item: 'Total',
            value: "${data.totalFee} GICT",
          ),
          const SizedBox(height: 6),
          _priceItem(
            item: 'fundTransfer.availableBalance'.tr,
            value: "${data.balance} GICT",
          ).backgroundColor(GicColors.black5.withOpacity(1)),
          const SizedBox(height: 12),
          TncWidget(
            labels: [
              'signal.tnc.section1'.tr,
              ' ${'signal.tnc.section2'.tr} ',
              'signal.tnc.section3'.tr,
            ],
            onTaps: [null, () => controller.onTapTermShow(), null],
          ),
        ],
      ).padding(
        horizontal: Dimens.horizontalPadding,
        vertical: Dimens.verticalPadding,
      );
    });
  }

  Widget _subscribePeriod(ChangeFeeProviderEntity data) {
    return [
      [
        Text(
          'label.signal.subscribeProvider.start'.tr,
          style: GicTextStyle.body4.copyWith(color: GicColors.black2),
        ),
        Text(
          Jiffy(data.startDate).yMMMd,
          style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(horizontal: 16),
      const SizedBox(height: 14),
      [
        Text(
          'label.signal.subscribeProvider.until'.tr,
          style: GicTextStyle.body4.copyWith(color: GicColors.black2),
        ),
        Text(
          Jiffy(data.endDate).yMMMd,
          style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(horizontal: 16),
    ]
        .toColumn()
        .padding(vertical: 16)
        .backgroundColor(GicColors.black4.withOpacity(.2))
        .clipRRect(all: 2);
  }

  Widget _priceItem({
    String item = '',
    String value = '0',
    bool isTotal = false,
  }) {
    return ListTile(
      title: Text(
        item,
        style: GicTextStyle.body2.copyWith(color: GicColors.black2),
      ),
      trailing: Text(
        value,
        style: GicTextStyle.body2.copyWith(
          color: isTotal ? GicColors.orange1 : GicColors.black2,
        ),
        textAlign: TextAlign.end,
      ),
      visualDensity: VisualDensity.compact,
      dense: true,
    ).backgroundColor(GicColors.black5.withOpacity(.2));
  }

  Widget _totalItem({String item = '', String value = '0'}) {
    return ListTile(
      title: Text(
        item,
        style: GicTextStyle.body2.copyWith(color: GicColors.black2),
      ),
      trailing: [
        Text(
          value,
          style: GicTextStyle.body2.copyWith(
            color: GicColors.orange1,
          ),
          textAlign: TextAlign.end,
        ),
      ].toRow(mainAxisSize: MainAxisSize.min),
      visualDensity: VisualDensity.compact,
      dense: true,
    ).backgroundColor(GicColors.black5.withOpacity(1));
  }

  Widget bottomNavigation() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
          visible: controller.showDepositButton.value,
          child: DefaultSubmitButton(
            label: 'label.depositBalance'.tr,
            onTap: () => Get.toNamed(Routes.deposit),
            isOutlineButton: false,
            noPadding: true,
          ),
        ),
        const SizedBox(height: 12),
        Visibility(
          visible: controller.showDepositButton.value,
          child: Text(
            '* ${"label.yourBalanceInsufficientWithIso".trParams({
                  "iso": "GICT"
                })}',
            style: GicTextStyle.caption1.copyWith(color: GicColors.red),
          ),
        ),
        DefaultSubmitButton(
          label: 'Subscribe'.tr,
          btnColor: controller.showDepositButton.value
              ? GicColors.black4
              : GicColors.orange1,
          isLoading: controller.isLoadingSubmit.value,
          noPadding: true,
          onTap: controller.showDepositButton.value
              ? null
              : () => controller.onTapProviderUpdate(),
        ),
        const SizedBox(height: 24),
      ],
    ).padding(horizontal: 16).safeArea();
  }
}
