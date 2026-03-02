import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_free_nft_detail_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/nft_properties.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

import 'detail_header.dart';

class MyFreeNftDetailView extends GetView<MyFreeNftDetailController> {
  const MyFreeNftDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicVerse.myFreeNft'.tr),
      body: _buildBody().safeArea(),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        Obx(() {
          final data = controller.detailNft.value;
          if (data == null) {
            return const DefaultShimmer(height: 48);
          }

          return DetailHeader(data: data).padding(horizontal: 16);
        }),
        const SizedBox(height: 16),
        Obx(() {
          final detailNft = controller.detailNft.value;
          if (detailNft == null) {
            return const DefaultShimmer(height: 64);
          }

          return NftProperties(attributes: detailNft.attributes);
        }),
      ],
    );
  }
}
