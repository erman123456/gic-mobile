import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/transfer_nft_controller.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:styled_widget/styled_widget.dart';

class ReceiveSection extends GetView<TransferNftController> {
  const ReceiveSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('gicVerse.transferNft.receive.instruction'.tr),
        const SizedBox(height: 4),
        Obx(
          () {
            if (controller.ownCryptoAddress.isEmpty) {
              return const DefaultShimmer(width: 200, height: 200);
            }
            return QrImage(
              data: controller.ownCryptoAddress.value,
              size: 200,
            );
          },
        ),
        _buildDivider(),
        const SizedBox(height: 8),
        Text(
          'gicVerse.transferNft.receive.instruction2'.tr,
          style: GicTextStyle.label,
        ).alignment(Alignment.centerLeft),
        const SizedBox(height: 8),
        DefaultTextFormField(
          labelText: 'label.yourAddress'.tr,
          controller: controller.addressReceiveCtrl,
          isReadOnly: true,
          suffixIcon: IconButton(
            onPressed: () {
              FlutterClipboard.copy(controller.ownCryptoAddress.value);
              successSnackbar('cryptoTransfer.receive.copiedToast'.tr);
            },
            icon: const Icon(
              Icons.content_copy_rounded,
              color: GicColors.orange1,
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
