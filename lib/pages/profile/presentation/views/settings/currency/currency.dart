import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/list_view_data.dart';

class Currency extends GetView<ProfileSettingController> {
  const Currency({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.currency'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final lists = controller.listCurrency;
    return ListView(
      children: <Widget>[
        Container(
          margin: const EdgeInsets.only(top: 2),
          height: 500,
          child: ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              final id = lists[index].id;
              final iso = lists[index].iso;
              return Obx(
                () => ListViewData(
                  isTrue: controller.currencySelected.value == lists[index].iso
                      ? true
                      : false,
                  name: iso,
                  onTap: () => controller.onTapListCurrency(id, iso),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
