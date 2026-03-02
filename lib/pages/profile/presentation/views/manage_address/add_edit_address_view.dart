import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/add_edit_address_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:styled_widget/styled_widget.dart';

class AddEditAddressView extends GetView<AddEditAddressController> {
  const AddEditAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: controller.isEditMode.isTrue
            ? 'manageAddress.editAddress'.tr
            : 'manageAddress.addNewAddress'.tr,
      ),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          isLoading: controller.isLoadingSave.isTrue,
          label: controller.isEditMode.isTrue ? 'btnEdit'.tr : 'btnSave'.tr,
          onTap: () => controller.saveAddress(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          Obx(
            () {
              final selected = controller.isoSelected.value;

              return DefaultMenuItem(
                leadingWidget: selected == null
                    ? null
                    : DefaultImageNetwork(
                        imageUrl: selected.leading,
                        width: 32,
                        height: 32,
                      ),
                titleText: selected == null
                    ? 'label.selectCurrency'.tr
                    : selected.name,
                arrowColor: GicColors.orange1,
                onTap: () => controller.selectIso(),
              );
            },
          ),
          const Divider(thickness: 8),
          Obx(
            () => FullScreenSelect<int>(
              isSearchable: false,
              isRequired: false,
              titleText: 'Network'.tr,
              btnSelectText: 'Select Network'.tr,
              currentItem: controller.networkSelected.value,
              items: controller.networkList,
              onChanged: (value) => controller.networkSelected.value = value,
              isReadOnly: controller.isoSelected.value == null,
              emptyListTitle: 'No Network',
              emptyListSubtitle: '',
            ).opacity(controller.isoSelected.value == null ? .4 : 1),
          ),
          DefaultTextFormField(
            controller: controller.labelCtrl,
            labelText: 'Label',
            isRequired: true,
            showAsterisk: false,
          ).padding(horizontal: 16),
          const SizedBox(height: 8),
          DefaultTextFormField(
            controller: controller.addressCtrl,
            labelText: 'Address',
            showAsterisk: false,
            suffixIcon: IconButton(
              onPressed: () => controller.onScanQrAddress(),
              icon: SvgPicture.asset(
                Assets.lIconlyScan,
                colorFilter:
                    const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
            ),
          ).padding(horizontal: 16),
        ],
      ),
    );
  }
}
