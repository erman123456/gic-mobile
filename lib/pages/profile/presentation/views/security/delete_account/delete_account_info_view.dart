import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/delete_account_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/views/security/delete_account/delete_account_reason_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class DeleteAccountInfoView extends GetView<DeleteAccountController> {
  const DeleteAccountInfoView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.important'.tr),
      body: _buildBody().safeArea(),
      bottomNavigationBar: Obx(() {
        return DefaultSubmitButton(
          label: 'btnNext'.tr,
          isLoading: controller.deleteInfo.value == null,
          onTap: () => Get.to(() => const DeleteAccountReasonView()),
        );
      }),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Obx(() {
          final info = controller.deleteInfo.value;

          if (info == null) {
            return const CircularProgressIndicator().center();
          }

          return DefaultHtmlWidget(htmlData: info);
        }),
      ],
    ).padding(all: 16);
  }
}
