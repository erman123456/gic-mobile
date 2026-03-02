import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_free_nft_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/nft_properties.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class ClaimFreeNftView extends GetView<ClaimFreeNftController> {
  const ClaimFreeNftView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicVerse.claimFreeNft.title'.tr),
      body: _buildBody().scrollable(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnClaimNow'.tr,
          isLoading: controller.isLoadingClaim.isTrue,
          onTap: controller.detailNft.value != null
              ? () => controller.claimNft()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final data = controller.detailNft.value;
      if (data == null) {
        return const CircularProgressIndicator().center();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          DefaultImageNetwork(
            imageUrl: data.image,
            width: .3.sw,
            height: .3.sw,
          ).clipRRect(all: 8),
          const SizedBox(height: 12),
          Text(data.name, style: GicTextStyle.body1),
          const SizedBox(height: 12),
          Text(
            '${'label.philosophy'.tr} :',
            style: GicTextStyle.caption1.copyWith(color: GicColors.blue1),
          ).alignment(Alignment.centerLeft).padding(horizontal: 16),
          DefaultHtmlWidget(
            htmlData: data.philosophy,
          ).padding(horizontal: 16),
          NftProperties(attributes: data.attributes),
        ],
      );
    });
  }
}
