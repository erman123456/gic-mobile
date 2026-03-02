import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/pdf_preview.dart';

class RequestTradingAccount extends GetView<GicTradeController> {
  const RequestTradingAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'requestTradingAccount.preview'.tr),
      body: _buildBody(),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(15),
        child: Obx(
          () {
            if (controller.isLoading.value) {
              return const ElevatedButton(
                onPressed: null,
                child: SizedBox(
                    width: 24, height: 24, child: CircularProgressIndicator()),
              );
            }
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: controller.buttonUnlockTrading.value
                      ? GicColors.orange1
                      : Colors.grey),
              onPressed: () => controller.buttonUnlockTrading.value
                  ? controller.requestLiveAccount(Get.arguments.toString())
                  : {},
              child: Text(
                'gicTrade.request'.tr,
                style: GicTextStyle.h5.copyWith(color: Colors.white),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: PdfPreview(
            title: 'Term & Condition',
            filePath: controller.tradingRules.value,
            fileNameDownload: 'Term & Condition.pdf',
          ),
        ).marginAll(16),
        Obx(
          () => InkWell(
            onTap: () => controller.onChangeCheckBoxTrading(),
            child: Row(
              children: <Widget>[
                Checkbox(
                  activeColor: GicColors.orange1,
                  value: controller.checkBoxTrading1.value,
                  onChanged: (val) => controller.onChangeCheckBoxTrading(),
                ),
                SizedBox(
                  width: 335,
                  child: Text(
                    'requestTradingAccount.section1'.tr,
                    style: GicTextStyle.body4.copyWith(color: GicColors.black2),
                  ),
                ),
              ],
            ).marginOnly(bottom: 12),
          ),
        ),
      ],
    );
  }
}
