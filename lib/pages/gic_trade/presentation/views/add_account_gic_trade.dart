import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/list_view_data.dart';

class AddAccountGicTrade extends GetView<GicTradeController> {
  const AddAccountGicTrade({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.addAccount'.tr),
      body: Obx(
        () => _buildBody(),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'gicTrade.request'.tr,
          isLoading: controller.isLoading.value,
          onTap: controller.unlockButtonAdd.value
              ? () =>
                  controller.requestDemoAccount('requestPromoAccount.title'.tr)
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    final lists = controller.requestType;
    return ListView(
      children: <Widget>[
        Container(
          margin: const EdgeInsets.only(top: 2),
          height: 500,
          child: ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              return Obx(() {
                final currList = controller.requestType[index];
                final id = currList.id;
                final name = currList.name;

                return ListViewData(
                  isTrue: currList.isTrue.value,
                  name: name,
                  onTap: () => controller.onTapRequestListAccount(id, name),
                );
              });
            },
          ),
        ),
      ],
    );
  }
}
