import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';

class RequestPromoAccount extends GetView<GicTradeController> {
  const RequestPromoAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'requestPromoAccount.title'.tr),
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
                  backgroundColor: controller.buttonUnlockPc.value
                      ? GicColors.orange1
                      : Colors.grey),
              onPressed: () => controller.buttonUnlockPc.value
                  ? controller.requestPromoAccount(Get.arguments.toString())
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
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Form(
            key: controller.formKeyPc,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  onChanged: (String value) => controller.validateFormPc(value),
                  decoration: InputDecoration(
                    labelText: 'form.gicTrade.promoCode'.tr,
                    isDense: true,
                  ),
                  controller: controller.promoCodeCtrl,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                ),
              ],
            ),
          ).marginOnly(left: 16, right: 16, top: 25, bottom: 30),
          TncWidget(
            labels: [
              '${'requestTradingAccount.section2'.tr} ',
              'requestTradingAccount.term2'.tr,
            ],
            onTaps: [null, () => controller.onTapTermShow()],
            isChecked: controller.checkBoxPc,
          ),
        ],
      ),
    );
  }
}
