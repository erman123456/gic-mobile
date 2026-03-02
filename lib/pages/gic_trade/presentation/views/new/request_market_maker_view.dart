import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_request_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/pdf_preview.dart';
import 'package:styled_widget/styled_widget.dart';

class RequestMarketMakerView extends GetView<GicTradeRequestController> {
  const RequestMarketMakerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'requestMarketMakerAccount.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'gicTrade.request'.tr,
          isLoading: controller.isLoadingMmRequest.value,
          onTap: controller.isMmTncChecked.value
              ? () => controller.requestMarketMakerAccount()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(
            () {
              final mmRules = controller.mmRules.value;
              if (mmRules == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return PdfPreview(
                title: 'Terms & Condition',
                filePath: mmRules,
                fileNameDownload: 'Terms & Condition.pdf',
                height: .7.sh,
              );
            },
          ).flexible(),
          const SizedBox(height: 8),
          Obx(
            () => Row(
              children: <Widget>[
                Checkbox(
                  activeColor: GicColors.orange1,
                  value: controller.isMmTncChecked.value,
                  onChanged: (val) => controller.isMmTncChecked.toggle(),
                ),
                Text(
                  'requestTradingAccount.section1'.tr + 'requestTradingAccount.section2'.tr + 'requestTradingAccount.section3'.tr ,
                  style: GicTextStyle.body4.copyWith(color: GicColors.black2),
                ).flexible(),
              ],
            )
                .ripple()
                .gestures(onTap: () => controller.isMmTncChecked.toggle()),
          ),
        ],
      ).padding(
        horizontal: Dimens.horizontalPadding,
        vertical: Dimens.verticalPadding,
      ),
    );
  }
}
