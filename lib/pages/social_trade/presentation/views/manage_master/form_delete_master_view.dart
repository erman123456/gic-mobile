import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/delete_master_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class FormDeleteMasterView extends GetView<DeleteMasterController> {
  const FormDeleteMasterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.deleteMaster.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TncWidget(
            labels: [
              'socialTrade.deleteMaster.terms1'.tr,
              ' ${'socialTrade.deleteMaster.terms2'.tr} ',
              'socialTrade.deleteMaster.terms3'.tr,
            ],
            onTaps: [null, () => controller.onTapTerm(), null],
          ).padding(horizontal: 8, vertical: 16),
          Obx(
            () => DefaultSubmitButton(
              label: 'socialTrade.deleteMasterMenu'.tr,
              isLoading: controller.isLoading.value,
              onTap: () => controller.sendDeleteRequest(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultTextFormField(
            labelText: 'form.nicknameLabel'.tr,
            controller: controller.nicknameCtrl,
            isReadOnly: true,
          ),
          Form(
            key: controller.formKey,
            child: DefaultTextFormField(
              isRequired: true,
              labelText: 'label.reason'.tr,
              controller: controller.reasonCtrl,
              minLines: 2,
              maxLength: 200,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'withdraw.info.title'.tr,
            style: GicTextStyle.h6,
          ).padding(bottom: 4),
          Obx(
            () {
              if (controller.information.value == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return Html(data: controller.information.value);
            },
          ),
        ],
      ).padding(horizontal: Dimens.horizontalPadding),
    );
  }
}
