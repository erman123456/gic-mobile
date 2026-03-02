import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follow_update_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class FollowUpdateView extends GetView<FollowUpdateController> {
  const FollowUpdateView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.updateFollow.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnUpdate'.tr,
          onTap: () => controller.updateFollowMethod(),
          isLoading: controller.isLoading.value,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Obx(() {
          // final masterData = controller.masterDetail.value;
          final statusFollowData = controller.statusFollowData.value;

          if (statusFollowData == null) {
            return const DefaultShimmer(height: 24, width: 100)
                .alignment(Alignment.centerLeft);
          }

          return Row(
            children: [
              Styled.widget(
                child: DefaultImageNetwork(
                  imageUrl: statusFollowData.image ?? '',
                  width: 34,
                  height: 34,
                  fit: BoxFit.cover,
                ),
              ).clipRRect(all: 18),
              const SizedBox(width: 12),
              Row(
                children: [
                  Text(
                    statusFollowData.masterAccountName ?? '',
                    style: GicTextStyle.caption1
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 4),
                  Visibility(
                    visible: statusFollowData.isVerified ?? false,
                    child: SvgPicture.asset(
                      Assets.blueCheck,
                      width: 12,
                      height: 12,
                    ),
                  ),
                ],
              )
            ],
          );
        }).padding(horizontal: Dimens.horizontalPadding, vertical: 12),
        const Divider(height: 1),
        Obx(
          () => RadioGroup(
            label: 'socialTrade.follow.method'.tr,
            isRequired: false,
            children: [
              DefaultRadio<String>(
                label: 'Copy',
                value: 'copy',
                groupValue: controller.currMethod.value,
                onChanged: (value) => controller.currMethod.value = value,
              ),
              DefaultRadio<String>(
                label: 'Reverse',
                value: 'reverse',
                groupValue: controller.currMethod.value,
                onChanged: (value) => controller.currMethod.value = value,
              ),
            ],
          ).alignment(Alignment.centerLeft),
        ).paddingSymmetric(vertical: 8, horizontal: Dimens.horizontalPadding),
        const Divider(height: 1),
        Obx(
          () => FullScreenSelect<num>(
            isRequired: false,
            titleText: 'socialTrade.follow.option'.tr,
            currentItem: controller.currMethodOption.value,
            items: controller.methodOptionList,
            onChanged: (value) => controller.currMethodOption.value = value,
          ),
        ),
        Obx(
          () => _followOptionAdditionalForm(),
        ).paddingSymmetric(horizontal: Dimens.horizontalPadding),
      ],
    );
  }

  Widget _followOptionAdditionalForm() {
    switch (controller.currMethodOption.value.value1) {
      case 2:
        return Form(
          key: controller.optionMultipliedFormKey,
          child: DefaultTextFormField(
            controller: controller.optionMultipliedByMaster,
            inputType: const TextInputType.numberWithOptions(decimal: true),
            // inputFormatters: [FormUtils.decimalFormatter],
            inputFormatters: [CommaTextInputFormatter()],
            labelText: 'Multiplied by'.tr,
            validator: (value) {
              if (GetUtils.isLowerThan(
                  double.tryParse(value ?? '0') ?? 0, 0.1)) {
                return 'Min 0.1';
              }

              return null;
            },
          ),
        );
      case 3:
        return Row(
          children: [
            Expanded(
              child: Slider(
                value: controller.optionFixedLot.value,
                onChanged: (val) =>
                    controller.optionFixedLot.value = val.toPrecision(1),
                min: 0.1,
                divisions: 9,
                label: 'Lot Size: ${controller.optionFixedLot.value}',
              ),
            ),
            Text('${controller.optionFixedLot.value} Lot'),
          ],
        );
      case 4:
        return Form(
          key: controller.optionRatioFormKey,
          child: DefaultTextFormField(
            controller: controller.optionRatioLot,
            prefix: const Text('GICT').paddingOnly(right: 12),
            labelText: 'Amount GICT / 0.1 Lots'.tr,
            inputType: const TextInputType.numberWithOptions(decimal: true),
            // inputFormatters: [FormUtils.decimalFormatter],
            inputFormatters: [CommaTextInputFormatter()],
            validator: (value) {
              if (GetUtils.isLowerThan(
                  double.tryParse(value ?? '0') ?? 0, 0.1)) {
                return 'Min 0.1';
              }

              return null;
            },
          ),
        );

      default:
        return const SizedBox();
    }
  }
}
