import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/subscribe_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class BillView extends GetView<SubscribeController> {
  const BillView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.totalFeeTitle'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'Subscribe'.tr,
          isLoading: controller.isLoadingSubmit.value,
          onTap: controller.doSubscribe,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final data = controller.data.value;

      if (data == null) {
        errorSnackbar("error getting data");
        return const SizedBox();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _priceItem(
              item: 'Signal Subscribe Fee',
              value: "${data.signalSubscribeFee} GICT"),
          const SizedBox(height: 12),
          _totalItem(
            item: 'Total',
            value: "${data.total} GICT",
            period: data.period,
          ),
          const SizedBox(height: 24),
          Obx(
            () {
              if (controller.guideInfoSignalBilling.value == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return Html(data: controller.guideInfoSignalBilling.value);
            },
          ),
          const Spacer(),
          TncWidget(
            labels: [
              'signal.tnc.section1'.tr,
              ' ${'signal.tnc.section2'.tr} ',
              'signal.tnc.section3'.tr
            ],
            onTaps: [null, () => controller.onTapTermShow(), null],
          ),
        ],
      ).padding(
          horizontal: Dimens.horizontalPadding,
          vertical: Dimens.verticalPadding);
    });
  }

  Widget _priceItem(
      {String item = '', String value = '0', bool isTotal = false}) {
    return ListTile(
      title: Text(item, style: GicTextStyle.body2),
      trailing: Text(
        value,
        style: GicTextStyle.body2.copyWith(
          color: isTotal ? GicColors.orange1 : null,
        ),
        textAlign: TextAlign.end,
      ),
      visualDensity: VisualDensity.compact,
      dense: true,
    ).backgroundColor(GicColors.black5.withOpacity(.2));
  }

  Widget _totalItem(
      {String item = '', String value = '0', String period = '-'}) {
    return ListTile(
      title: Text(item, style: GicTextStyle.body2),
      trailing: [
        Text(
          value,
          style: GicTextStyle.body2.copyWith(
            color: GicColors.orange1,
          ),
          textAlign: TextAlign.end,
        ),
        Text(
          '/$period',
          style: GicTextStyle.body2,
          textAlign: TextAlign.end,
        ),
      ].toRow(mainAxisSize: MainAxisSize.min),
      visualDensity: VisualDensity.compact,
      dense: true,
    ).backgroundColor(GicColors.black5.withOpacity(1));
  }
}
