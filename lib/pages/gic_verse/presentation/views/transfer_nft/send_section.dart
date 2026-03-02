import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/transfer_nft_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:styled_widget/styled_widget.dart';

class SendSection extends GetView<TransferNftController> {
  const SendSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: controller.depositFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final type = controller.type.value;
              final data = controller.nftDetail.value;
              final dataFree = controller.freeNftDetail.value;

              if (type == 1) {
                if (data == null) {
                  return const DefaultShimmer(width: 200, height: 64).center();
                }

                return _buildHeader(data);
              } else if (type == 2) {
                if (dataFree == null) {
                  return const DefaultShimmer(width: 200, height: 64).center();
                }
                return _buildHeaderFreeNFt(dataFree);
              } else {
                return const SizedBox();
              }
            }),
            const SizedBox(height: 16),
            Text(
              'gicVerse.transferNft.send.instruction'.tr,
              style: GicTextStyle.label,
            ),
            const SizedBox(height: 6),
            Obx(
              () => DefaultTextFormField(
                labelText: 'cryptoTransfer.send.label.address'
                    .trParams({'iso': 'WGICT'}),
                hintText: 'BEP20',
                controller: controller.addressSendCtrl,
                errorText: controller.errorAddressSendCtrl.value,
                showAsterisk: false,
                suffixIcon: IconButton(
                  onPressed: () => controller.onScanQrAddress(),
                  icon: SvgPicture.asset(
                    Assets.lIconlyScan,
                    colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Obx(
              () {
                final gasFee = controller.gasFee.value;
                if (gasFee == null && controller.addressSendCtrl.text.isEmpty) {
                  return const SizedBox();
                }

                if (gasFee == null) {
                  return DefaultShimmer(width: 1.sw, height: 48);
                }

                return Row(children: [
                  Text('Gas Fee', style: GicTextStyle.body2),
                  const Spacer(),
                  Text(
                    '-${gasFee.amount}',
                    style: GicTextStyle.h6.copyWith(color: GicColors.red),
                  ),
                  const SizedBox(width: 4),
                  Text(gasFee.iso, style: GicTextStyle.h6),
                ]).padding(horizontal: 8, vertical: 8).decorated(
                      color: GicColors.black4.withOpacity(.2),
                      borderRadius: BorderRadius.circular(4),
                    );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(MyNftEntity data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DefaultImageNetwork(
          imageUrl: data.image,
          width: 64,
          height: 64,
        ).clipRRect(all: 16),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(data.name, style: GicTextStyle.body1),
            const SizedBox(height: 2),
            Text('Category: ${data.accountType.name}'),
            const SizedBox(height: 2),
            [
              DefaultImageNetwork(
                imageUrl: data.rarity.image,
                width: 18,
                height: 18,
              ),
              const SizedBox(width: 8),
              Text(data.rarity.name),
            ].toRow(),
          ],
        ),
      ],
    );
  }

  Widget _buildHeaderFreeNFt(MyFreeNftEntity data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultImageNetwork(
          imageUrl: data.image,
          width: 64,
          height: 64,
        ).clipRRect(all: 16),
        const SizedBox(width: 16),
        Text(data.name, style: GicTextStyle.body1),
      ],
    );
  }
}
