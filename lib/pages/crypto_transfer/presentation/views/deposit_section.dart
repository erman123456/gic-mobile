import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/pages/crypto_transfer/presentation/controllers/crypto_transfer_controller.dart';

class DepositSection extends GetView<CryptoTransferController> {
  const DepositSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final appFeatures = controller.featDepo.value;
      if (appFeatures == null) {
        return const CircularProgressIndicator().center();
      }

      if (!appFeatures.isActive) {
        return Text(appFeatures.description).center();
      }
      return SingleChildScrollView(child: buildBody());
    });
  }

  Widget buildBody() {
    return Obx(() {
      final cryptoData = controller.cryptoAddrData.value;
      if (cryptoData == null) {
        return const CircularProgressIndicator().center();
      }

      if (!cryptoData.isGenerated) {
        return _generateAddress();
      }

      return _showAddress();
    });
  }

  Widget _generateAddress() {
    return Column(
      children: [
        Obx(
          () => DefaultSubmitButton(
            isLoading: controller.isLoadingGenAddress.isTrue,
            label: 'cryptoTransfer.receive.btnGenerate'.tr,
            onTap: () => controller.generateAddress(),
          ),
        ),
        const SizedBox(height: 16),
        DefaultHtmlWidget(
            htmlData: controller.cryptoAddrData.value?.info ?? ''),
      ],
    );
  }

  Widget _showAddress() {
    return Column(
      children: [
        Obx(
          () => Text(
            'cryptoTransfer.receive.info'.trParams({
              'iso': controller.iso.value,
            }),
            style: GicTextStyle.label,
          ),
        ).padding(bottom: 4),
        Obx(
          () {
            final cryptoAddr = controller.cryptoAddrData.value?.address;
            if (cryptoAddr == null) {
              return const SizedBox();
            }

            if (cryptoAddr.isEmpty) {
              return const DefaultShimmer(width: 200, height: 200);
            }

            return QrImage(
              data: cryptoAddr,
              size: 200,
            );
          },
        ),
        _buildDivider(),
        Obx(
          () => Text(
            'cryptoTransfer.receive.manual.info'.trParams({
              'iso': controller.iso.value,
            }),
            style: GicTextStyle.label,
          ),
        ).padding(top: 8, bottom: 6).alignment(Alignment.centerLeft),
        Obx(
          () => DefaultTextFormField(
            labelText: 'cryptoTransfer.receive.label.address'.trParams({
              'iso': controller.iso.value,
            }),
            controller: controller.addressReceiveCtrl,
            isReadOnly: true,
            suffixIcon: IconButton(
              onPressed: () {
                FlutterClipboard.copy(
                  controller.cryptoAddrData.value?.address ?? '',
                );
                successSnackbar('cryptoTransfer.receive.copiedToast'.tr);
              },
              icon: const Icon(
                Icons.content_copy_rounded,
                color: GicColors.orange1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const Expanded(child: Divider(color: GicColors.black4)),
        Text(
          'label.or'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).paddingSymmetric(horizontal: 19),
        const Expanded(child: Divider(color: GicColors.black4)),
      ],
    ).marginSymmetric(vertical: 16);
  }
}
