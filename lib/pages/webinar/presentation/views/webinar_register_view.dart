import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/webinar/presentation/controllers/webinar_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:styled_widget/styled_widget.dart';

class WebinarRegisterView extends GetView<WebinarController> {
  const WebinarRegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'webinar.register.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(() {
        final canSubmit = controller.referralType.value.value1 != 0;
        return DefaultSubmitButton(
          label: 'btnRegister'.tr,
          isLoading: controller.isLoading.value,
          onTap: !canSubmit ? null : () => controller.tapRegister(),
        );
      }),
    );
  }

  Widget _buildBody() {
    final detail = controller.webinarDetail.value;
    if (detail == null) {
      Get.back();
      return const SizedBox();
    }

    final userInfo = controller.userInfo;

    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                detail.title,
                style: GicTextStyle.h4.copyWith(color: GicColors.black1),
              ).marginOnly(top: 16, bottom: 24),
              DefaultTextFormField(
                isReadOnly: true,
                labelText: 'form.nameHint'.tr,
                initialValue: userInfo.fullName,
              ),
              DefaultTextFormField(
                isReadOnly: true,
                labelText: 'Email'.tr,
                initialValue: userInfo.email,
              ),
              DefaultTextFormField(
                isReadOnly: true,
                labelText: 'form.phoneLabel'.tr,
                initialValue: userInfo.phone,
              ),
            ],
          ).padding(horizontal: 16, bottom: 16),
          const Divider(height: 1),
          Obx(
            () => FullScreenSelect<int>(
              titleText: 'webinar.register.referralType'.tr,
              currentItem: controller.referralType.value,
              items: controller.referralTypes,
              onChanged: (value) => controller.referralType.value = value,
            ),
          ),
          DefaultTextFormField(
            controller: controller.communityNameCtrl,
            isRequired: false,
            labelText: 'webinar.register.referralCommunityName.label'.tr,
            hintText: 'webinar.register.referralCommunityName.hint'.tr,
          ).padding(horizontal: 16),
        ],
      ),
    );
  }
}
