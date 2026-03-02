import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/list_view_data.dart';

class ChangeLanguage extends GetView<ProfileSettingController> {
  const ChangeLanguage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.language'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final lists = controller.listLanguage;
    return ListView(
      children: <Widget>[
        Container(
          margin: const EdgeInsets.only(top: 2),
          height: 500,
          child: ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              final key = lists[index].key;
              final name = lists[index].name;
              return Obx(
                () => ListViewData(
                  isTrue: controller.languageSelected.value == lists[index].name
                      ? true
                      : false,
                  name: lists[index].name,
                  onTap: () => controller.onTapListLanguage(key, name),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
