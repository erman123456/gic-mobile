import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/bridge/presentation/controllers/bridge_controller.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/faq_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class BridgeView extends GetView<BridgeController> {
  const BridgeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Obx(() {
        final appFeatures = controller.appFeatures.value;
        if (appFeatures == null) {
          return const CircularProgressIndicator().center();
        }
        if (!appFeatures.isActive) {
          return Text(appFeatures.description).center();
        }
        return SingleChildScrollView(child: _buildBody());
      }),
      bottomNavigationBar: Obx(
        () {
          final appFeatures = controller.appFeatures.value;
          if (appFeatures == null) {
            return const CircularProgressIndicator().center();
          }
          return DefaultSubmitButton(
            label: 'label.convert'.tr,
            isLoading: controller.isLoading.value,
            onTap: (controller.fromAmountCtrl.toString().isNotEmpty &&
                    appFeatures.isActive)
                ? () => controller.convert()
                : null,
          );
        },
      ),
    );
  }

  DefaultAppBar _buildAppBar() {
    PopupMenuEntry<int> menuItem(int value, String label) {
      return PopupMenuItem(
        value: value,
        child: Text(
          label,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ),
      );
    }

    return DefaultAppBar(
      title: 'GIC Bridge'.tr,
      actions: [
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyVectorPoint3,
            width: 15,
            height: 15,
            colorFilter:
                const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) {
            switch (selectedIndex) {
              case 1:
                Get.to(
                  () => FaqView(
                    title: 'FAQ Bridge'.tr,
                    faqLists: controller.faqLists.toList(),
                  ),
                );
                break;
            }
          },
          itemBuilder: (_) => [
            menuItem(1, 'profile.support.faq'.tr),
          ],
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'bridge.description'.tr,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ).padding(bottom: 23),
        Obx(
          () => _amountValue(
            label: 'exchange.from'.tr,
            value: controller.fromIsoSelected.value.value2,
            formKey: controller.fromAmountKey,
            controller: controller.fromAmountCtrl,
            inputTextLabel: 'label.quantity'.tr,
            isoLabel: controller.fromIsoSelected.value.value1,
            iconUrl: controller.iconPathFrom.value,
            balance: controller.balanceFrom.value,
            suffixIcon: TextButton(
              onPressed: () => controller.onTapMax(),
              child: Text(
                'fundTransfer.max'.tr,
                style: GicTextStyle.body2.copyWith(
                  color: GicColors.orange1,
                ),
              ),
            ),
            onIsoTap: () => controller.onFromIsoChange(),
          ),
        ).padding(left: 5, right: 5),
        SvgPicture.asset(
          Assets.exchange,
          colorFilter: const ColorFilter.mode(GicColors.white, BlendMode.srcIn),
          width: 18,
          height: 18,
        )
            .paddingAll(4)
            .backgroundColor(GicColors.orange1)
            .clipOval()
            .padding(vertical: 16)
            .gestures(
              onTap: () => controller.onTapChangeCoin(
                iconFromParam: controller.iconPathFrom.value,
                balanceFromParam: controller.balanceFrom.value,
                isoLabelFromParam: controller.fromIsoSelected.value,
              ),
            ),
        Obx(
          () => _amountValue(
            isInputEnabled: false,
            isAutoFocused: false,
            label: 'exchange.to'.tr,
            value: controller.toIsoSelected.value.value2,
            formKey: controller.toAmountKey,

            /// gara-gara 1:1 exchange-nya
            controller: controller.fromAmountCtrl,
            inputTextLabel: '0.0',
            isoLabel: controller.toIsoSelected.value.value1,
            iconUrl: controller.iconPathTo.value,
            balance: controller.balanceTo.value,
            onIsoTap: () => controller.onToIsoChange(),
          ),
        ).padding(left: 5, right: 5, bottom: 29),
        _buildNote(),
      ],
    ).padding(
      horizontal: 16,
      vertical: 18,
    );
  }

  Column _buildNote() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'exchange.note'.tr,
          textAlign: TextAlign.left,
          style: GicTextStyle.h6Bold.copyWith(color: GicColors.black1),
        ).padding(bottom: 4),
        Obx(
          () {
            if (controller.bridgeInfo.value == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return Html(
              data: controller.bridgeInfo.value,
              onLinkTap: (url, _, __, ___) {
                if (url != null) {
                  Utils.openUrl(url);
                }
              },
            );
          },
        )
      ],
    );
  }

  Widget _amountValue({
    required String label,
    required String value,
    required GlobalKey<FormState> formKey,
    required TextEditingController controller,
    required String inputTextLabel,
    required String isoLabel,
    required String iconUrl,
    required double balance,
    required VoidCallback? onIsoTap,
    bool isInputEnabled = true,
    bool isAutoFocused = true,
    Widget? suffixIcon,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: GicTextStyle.body2.copyWith(color: GicColors.black2),
            ),
            const Spacer(),
            Text(
              value,
              style: GicTextStyle.h6.copyWith(color: GicColors.black2),
            ),
            const SizedBox(width: 16),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                DefaultImageNetwork(
                  imageUrl: iconUrl,
                  width: 21,
                  height: 21,
                ),
                Text(
                  isoLabel,
                  style: GicTextStyle.body2.copyWith(color: GicColors.orange1),
                ).padding(left: 5),
                SvgPicture.asset(
                  Assets.lIconlyArrowRight2,
                  colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                  width: 21,
                  height: 21,
                ),
              ],
            )
                .alignment(Alignment.centerRight)
                .ripple()
                .gestures(onTap: onIsoTap),
          ],
        ),
        Form(
          key: formKey,
          child: TextFormField(
            enabled: isInputEnabled,
            autofocus: isAutoFocused,
            controller: controller,
            inputFormatters: [CommaTextInputFormatter()],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (value) {
              final amount = double.tryParse(value ?? '0') ?? 0;
              if (GetUtils.isLowerThan(amount, 0.1)) {
                return 'Min 0.1';
              }

              if (amount > balance) {
                return 'error.insufficientBalance'.tr;
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: inputTextLabel,
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              hintStyle: GicTextStyle.body2.copyWith(color: GicColors.black2),
              suffixIcon: suffixIcon,
            ),
          ),
        ),
        Text(
          'Balance : $balance',
          style: GicTextStyle.body5.copyWith(color: GicColors.black3),
        ).padding(top: 5, bottom: 5),
      ],
    )
        .padding(horizontal: 8, top: 12, bottom: 4)
        .backgroundColor(GicColors.black5)
        .clipRRect(all: 5);
  }
}
