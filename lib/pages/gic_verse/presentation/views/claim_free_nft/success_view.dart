import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_free_nft_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/_components/button_with_icon_small.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button_with_icon.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class SuccessView extends GetView<ClaimFreeNftController> {
  const SuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: 'label.congratulation'.tr,
          hideBackButton: true,
        ),
        body: _buildBody().width(1.sw),
        bottomNavigationBar: DefaultButtonWithIcon(
          svgAssets: Assets.lIconlyActivity,
          label: 'gicVerse.myFreeNft'.tr,
          onTap: () => controller.goToMyFreeNft(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        const SizedBox(height: 32),
        Obx(() {
          final data = controller.detailNft.value;
          if (data == null) {
            return DefaultShimmer(width: .5.sw, height: .5.sw);
          }

          return DefaultImageNetwork(
            imageUrl: data.image,
            height: .5.sw,
            width: .5.sw,
          );
        }).clipRRect(all: 8),
        const SizedBox(height: 16),
        Text(
          '${'label.congratulation'.tr} !\n${'gicVerse.claimFreeNft.success.subtitle'.tr}',
          style: GicTextStyle.body1,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        ButtonWithIconSmall(
          svgAsset: Assets.lIconlyDownload,
          label: 'DOWNLOAD NFT',
          onTap: () => controller.downloadNft(),
        ),
      ],
    );
  }
}
