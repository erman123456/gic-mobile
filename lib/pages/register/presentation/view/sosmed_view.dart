import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/register_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/empty_app_bar.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/widget/searchable_select.dart';
import 'package:styled_widget/styled_widget.dart';

class SosmedView extends GetView<RegisterController> {
  const SosmedView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EmptyAppBar(),
      body: SingleChildScrollView(
        child: _buildBody().marginSymmetric(horizontal: 16),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'auth.signUp'.tr.capitalizeFirst!,
          isLoading: controller.isLoadingRegisterSosmed.value,
          onTap: () => controller.registerSosmed(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'auth.signUp'.tr.capitalize!,
          style: GicTextStyle.h4.copyWith(color: GicColors.black1),
        ),
        Text(
          'auth.signUpSubtitle'.tr,
          style: GicTextStyle.label,
        ).marginOnly(top: 6),
        Form(
          key: controller.sosmedFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(() {
                final searchSelect = SearchableSelect<String>(
                  titleText: 'auth.signUp.codeArea'.tr,
                  activeItem: controller.phoneArea.value,
                  items: controller.phoneAreaList,
                  btnSelectText: 'btnSelect'.tr,
                  onResult: (res) => controller.phoneArea.value = res,
                );

                return DefaultTextFormField(
                  isReadOnly: controller.isLoading.value,
                  labelText: 'form.phoneLabel'.tr,
                  hintText: 'form.phoneHint'.tr,
                  controller: controller.phoneNumberCtrl,
                  errorText: controller.phoneErrMsg.value,
                  showAsterisk: false,
                  onChanged: (_) => controller.phoneErrMsg.value = null,
                  validator: (value) => FormUtils.phoneValidation(value),
                  inputType: TextInputType.phone,
                  inputFormatters: [FormUtils.phoneNumberFormatter],
                  prefix: Text(
                    controller.phoneArea.value.value1,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  )
                      .padding(right: 8)
                      .gestures(onTap: () => Get.to(() => searchSelect)),
                );
              }).marginOnly(top: 16),
              Obx(
                () => DefaultTextFormField(
                  isReadOnly: controller.isLoading.value,
                  labelText: 'form.referralLabel'.tr,
                  hintText: 'form.referralHint'.tr,
                  controller: controller.referralEmailCtrl,
                  errorText: controller.referralErrMsg.value,
                  isRequired: false,
                  onChanged: (_) => controller.referralErrMsg.value = null,
                  validator: (value) {
                    if (value == '') return null;
                    if (!GetUtils.isEmail(value ?? '')) {
                      return 'form.error.emailNotValid'.tr;
                    }
                    return null;
                  },
                ),
              ).marginOnly(top: 16),
            ],
          ),
        ),
      ],
    );
  }
}
