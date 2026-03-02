import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:styled_widget/styled_widget.dart';

class DeleteAccount extends GetView<GicTradeController> {
  const DeleteAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () => Get.back(),
          child: const Icon(
            Icons.close,
            color: Colors.black,
          ),
        ),
      ),
      Text(
        'label.deleteAccountTitle'.tr,
        style: GicTextStyle.button1,
      ),
      const SizedBox(height: 16),
      Form(
        key: controller.formKey,
        child: TextFormField(
          validator: (value) => FormUtils.requiredValidation(value),
          minLines: 3,
          maxLines: 3,
          keyboardType: TextInputType.multiline,
          decoration: InputDecoration(
            labelText: '${'label.reason'.tr} *',
            hintText: 'profile.security.deleteAccount.reasonInput'.tr,
            isDense: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: GicColors.black3,
              ),
            ),
          ),
          controller: controller.reasonCtrl,
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ).padding(horizontal: 16),
      const SizedBox(height: 32),
      buttonAction(),
    ].toColumn(mainAxisSize: MainAxisSize.min).card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
        ).center().padding(horizontal: 16);
  }

  Widget buttonAction() {
    return [
      DefaultButton(
        label: 'btnCancel'.tr,
        onPressed: () => Get.back(),
        isActive: false,
      ).flexible(),
      const SizedBox(width: 10),
      DefaultButton(
        label: 'btnDelete'.tr,
        onPressed: () => controller.deleteAccount(),
      ).flexible(),
    ].toRow().padding(horizontal: 16, bottom: 20);
  }
}
