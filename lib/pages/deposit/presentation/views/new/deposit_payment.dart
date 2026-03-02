import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_recommendation_entity.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/fullscreen_select_bank.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/fullscreen_select_destination.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/manual_deposit_payment.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class DepositPayment extends GetView<DepositController> {
  const DepositPayment({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Obx(
        () {
          if (controller.isLoadFirstData.isTrue) {
            return const CircularProgressIndicator().center();
          }

          return _buildBody();
        },
      ),
    );
  }

  Widget _buildBody() {
    return [
      Text('deposit.methodTitle'.tr, style: GicTextStyle.body2)
          .padding(bottom: 4)
          .padding(horizontal: 16),
      Obx(
        () {
          final depositMethod = controller.depositMethod.value;
          if (depositMethod == null) {
            return const DefaultShimmer(height: 32);
          }

          return FullScreenSelectBank(
            isRequired: true,
            titleText: 'label.paymentMethod'.tr,
            selectedItem: controller.depositMethodSection.value,
            depositMethod: depositMethod,
            onChanged: (value) => controller.depositMethodSection.value = value,
          );
        },
      ),
      Visibility(
        visible: controller.depositMethodSection.value.depositType ==
            DepositController.depositTypeManual,
        child: const ManualDepositPayment(),
      ),
      guideInfo().padding(horizontal: 16),
      form(),
      const SizedBox(height: 10),
      Obx(() {
        final isDisabled = controller.isLoadingConversion.isTrue;

        return SvgPicture.asset(
          Assets.exchange,
          colorFilter: const ColorFilter.mode(GicColors.white, BlendMode.srcIn),
          width: 18,
          height: 18,
        )
            .paddingAll(4)
            .backgroundColor(isDisabled ? GicColors.black4 : GicColors.orange1)
            .clipOval()
            .padding(vertical: 16)
            .gestures(
              onTap: isDisabled ? null : () => controller.onToggleCurrency(),
            );
      }).center(),
      toBeDeposit(),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget guideInfo() => Visibility(
        visible: controller.depositMethodSection.value.info.isNotEmpty,
        child: [
          const SizedBox(height: 12),
          Text('label.information'.tr, style: GicTextStyle.h6),
          const SizedBox(height: 6),
          DefaultHtmlWidget(
            htmlData: controller.depositMethodSection.value.info,
          ),
          Visibility(
            visible: controller.depositMethodSection.value.depositType ==
                DepositController.depositTypeAuto,
            child: _idDepositSection(),
          ),
        ].toColumn(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
        ),
      );

  List<Widget> amountCard() {
    final list = controller.isIdr.value
        ? controller.idrRecommendationList
        : controller.gictRecommendationList;

    return list.map((e) => amountItem(item: e)).toList();
  }

  Widget amountItem({required AmountEntity item}) {
    final amountFormatted =
        double.parse(item.amount.toString()).toPriceFormat(noDecimal: true);
    return Text(
      amountFormatted,
      style: GicTextStyle.body2,
    )
        .padding(horizontal: 14, vertical: 8)
        .ripple()
        .decorated(
          color: item.amount == controller.amountCtrlInNum.value
              ? GicColors.orange1.withOpacity(.4)
              : GicColors.black5,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: item.amount == controller.amountCtrlInNum.value
                ? GicColors.orange1
                : GicColors.black4,
          ),
        )
        .padding(horizontal: 5)
        .gestures(
          onTap: () => controller.amountCtrl.text = item.amount.toString(),
        );
  }

  Widget form() {
    return Form(
      onChanged: () => controller.validateForm(),
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Visibility(
            visible: controller.depositMethodSection.value.depositType ==
                DepositController.depositTypeManual,
            child: manualDepositExtraForm(),
          ),
          Obx(
            () => Visibility(
              visible: controller.depositMethodSection.value.name ==
                  DepositController.duitkuOvoKey,
              child: DefaultTextFormField(
                // isReadOnly: controller.isLoading.value,
                labelText: 'form.phoneLabel'.tr,
                hintText: 'form.phoneHint'.tr,
                controller: controller.phoneNumberCtrl,
                // errorText: controller.phoneErrMsg.value,
                showAsterisk: false,
                // onChanged: (_) => controller.phoneErrMsg.value = null,
                validator: (value) => FormUtils.phoneValidation(value),
                inputType: TextInputType.phone,
                inputFormatters: [FormUtils.phoneNumberFormatter],
                prefix: Text(
                  "0".tr,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ).padding(right: 8),
              ),
            ),
          ).padding(horizontal: 16),
          Obx(
            () => FullScreenSelectDestination<int>(
              isRequired: true,
              titleText: 'label.walletDestination'.tr,
              btnSelectText: 'label.walletDestination'.tr,
              currentItem: controller.accountToSection.value,
              items: controller.accountList,
              onChanged: (value) => controller.accountToSection.value = value,
            ),
          ),
          const SizedBox(height: 30),
          Text('legForm.wealthData.depositAmount'.tr, style: GicTextStyle.body2)
              .padding(bottom: 15, horizontal: 16),
          Obx(
            // amount
            () {
              return Wrap(
                runSpacing: 8,
                children: amountCard(),
              ).scrollable();
            },
          ).height(130).padding(horizontal: 16),
          DefaultTextFormField(
            controller: controller.amountCtrl,
            suffixIcon: Text(
              controller.isIdr.value ? 'IDR' : 'GICT',
              style: GicTextStyle.body2,
            ).padding(right: 8),
            suffixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
            labelText: 'deposit.duitku.label.inputAmount'.tr,
            inputType: TextInputType.number,
            inputFormatters: [CommaTextInputFormatter()],
            showAsterisk: false,
            errorText: controller.amountErr.value,
          ).padding(horizontal: 16),
        ],
      ),
    );
  }

  Widget toBeDeposit() {
    final isIdr = controller.isIdr.value;
    return [
      Text('deposit.toBeDeposit'.tr, style: GicTextStyle.body2),
      const SizedBox(height: 6),
      [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: isIdr
                ? '${controller.amountConverter.value?.gict.toPriceFormat() ?? 0} '
                : '${controller.amountConverter.value?.idr.toPriceFormat() ?? 0} ',
            style: GicTextStyle.h5,
            children: [
              TextSpan(
                text: isIdr ? 'GICT' : 'IDR',
                style: GicTextStyle.body2.copyWith(color: GicColors.orange1),
              ),
            ],
          ),
        ).alignment(Alignment.topRight),
        // RichText(
        //   textAlign: TextAlign.center,
        //   text: TextSpan(
        //     text: '~ ${controller.amountConverter.value?.usdt ?? 0} ',
        //     style: GicTextStyle.body4,
        //     children: [
        //       TextSpan(
        //         text: 'USD',
        //         style: GicTextStyle.caption2.copyWith(color: GicColors.orange1),
        //       ),
        //     ],
        //   ),
        // ).alignment(Alignment.topRight),
      ]
          .toColumn()
          .padding(all: 10)
          .border(all: 1, color: GicColors.black4)
          .backgroundColor(GicColors.black5),
      const SizedBox(height: 6),
      Text(
        'deposit.conversionNote'.tr,
        style: GicTextStyle.caption2,
        textAlign: TextAlign.right,
      ),
      const SizedBox(height: 32),
    ]
        .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
        .padding(horizontal: 16);
  }

  Widget _idDepositSection() {
    return Obx(
      () {
        final idDeposit =
            controller.depositMethodSection.value.bankInfo?.depositId;

        return Row(
          children: [
            Text(
              'ID Deposit:'.tr,
              style: GicTextStyle.h6.copyWith(color: GicColors.black2),
            ).padding(right: 16),
            Text(
              '$idDeposit',
              style: GicTextStyle.h6.copyWith(color: GicColors.black1),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                FlutterClipboard.copy('$idDeposit');
                successSnackbar('dialog.copiedToClipboard'.tr);
              },
              child: Text('btnCopy'.tr),
            ),
          ],
        )
            .padding(left: 32, right: 24, vertical: 2)
            .backgroundColor(GicColors.black5.withOpacity(.2));
      },
    );
  }

  Widget manualDepositExtraForm() {
    return [
      Text(
        'deposit.transfer.pleaseWait'.tr,
        style: GicTextStyle.body5.copyWith(color: GicColors.black2),
      ).padding(vertical: 16, horizontal: 16),
      const Divider(height: 1, color: GicColors.black4),
      Obx(
        () => DefaultMenuItem(
          titleText: 'deposit.transfer.label.receiptPhoto'.tr,
          isUploadImage: true,
          imagePath: controller.receiptFilePath.value,
          onTap: () => controller.selectReceipt(),
        ),
      ),
      const Divider(height: 1, color: GicColors.black4),
      const SizedBox(height: 20),
      Obx(
        () => FullScreenSelect<int>(
          isRequired: true,
          titleText: 'deposit.transfer.label.fromBank'.tr,
          titleTextStyle: GicTextStyle.body2,
          btnSelectText: 'deposit.transfer.label.fromBank'.tr,
          currentItem: controller.bankSelection.value,
          items: controller.bankList,
          onChanged: (value) => controller.bankSelection.value = value,
        ),
      ),
      const SizedBox(height: 20),
      DefaultTextFormField(
        controller: controller.senderNameCtrl,
        labelText: 'deposit.transfer.label.senderName'.tr,
        showAsterisk: false,
      ).padding(horizontal: 16, bottom: 20),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }
}
