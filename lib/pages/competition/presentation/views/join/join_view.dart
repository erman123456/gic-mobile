import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/join_controller.dart';
import 'package:gic_mobile/pages/competition/presentation/views/join/category_item.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class JoinView extends GetView<JoinController> {
  const JoinView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'competition.join.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TncWidget(
            labels: [
              'competition.join.tnc.section1'.tr,
              'competition.join.tnc.section2'.tr,
              'competition.join.tnc.section3'.tr,
            ],
            onTaps: [null, () => controller.onTapShowTerms(), null],
          ).padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 8),
          Obx(
            () => DefaultSubmitButton(
              label: 'btnSubmit'.tr,
              isLoading: controller.isLoadingSubmit.value,
              onTap: controller.canSubmit.value
                  ? () => controller.onTapSubmitJoin()
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _categoryTitle().flexible(),
            const SizedBox(height: 8),
            _categoryList().flexible(),
            _categoryInfo(),
          ],
        ).padding(horizontal: Dimens.horizontalPadding),
        _joinForm(),
      ],
    )
        .padding(
          vertical: Dimens.verticalPadding,
        )
        .scrollable();
  }

  Widget _categoryTitle() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'competition.join.category.title'.tr,
          style: GicTextStyle.h6,
        ),
        const Spacer(),
        Text(
          'competition.join.category.equity'.tr,
          style: GicTextStyle.body5.copyWith(color: GicColors.secondary),
        ),
      ],
    );
  }

  Widget _categoryList() {
    return Obx(() {
      final isLoading = controller.categoryLoading.value;

      return ListView.separated(
        shrinkWrap: true,
        physics: const ClampingScrollPhysics(),
        itemCount: isLoading ? 4 : controller.categoryList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 4),
        itemBuilder: (_, i) {
          if (isLoading) {
            return const DefaultShimmer(
              width: double.infinity,
              height: 42,
            );
          }

          return CategoryItem(item: controller.categoryList[i]);
        },
      );
    });
  }

  Widget _categoryInfo() {
    return Obx(
      () {
        final info = controller.categoryInfo.value;
        if (info == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Html(data: info);
      },
    );
  }

  Widget _joinForm() {
    return Form(
      key: controller.formKey,
      onChanged: () => controller.checkIfCanSubmit(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultTextFormField(
            labelText: 'form.nicknameLabel'.tr,
            controller: controller.nicknameCtrl,
            validator: (val) {
              if (!GetUtils.isUsername(val ?? '')) {
                return 'form.error.nicknameNotValid'.tr;
              }

              return FormUtils.requiredValidation(val);
            },
          ).padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 4),
          const Divider(height: 1),
          Obx(
            () => DefaultMenuItem(
              titleText: 'label.profilePhoto'.tr,
              isUploadImage: true,
              imagePath: controller.userPhotoPath.value,
              onTap: () => controller.selectPhoto(),
            ),
          ),
          Obx(
            () {
              final selected = controller
                  .traderAccountSelected.value?.accountNumber
                  .toString();
              return DefaultMenuItem(
                titleText: 'gicTrade.manageMaster.selectTraderAccount'.tr,
                trailingText: selected ?? 'btnSelect'.tr,
                onTap: () => controller.onTapSelectAccountTrade(),
              );
            },
          ),
        ],
      ),
    );
  }
}
