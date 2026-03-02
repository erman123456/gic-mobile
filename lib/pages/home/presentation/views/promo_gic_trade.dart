import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class PromoGicTrade extends GetView<HomeController> {
  const PromoGicTrade({Key? key}) : super(key: key);

  static const _imageSize = 160.0;

  @override
  Widget build(BuildContext context) {
    final refreshHelper = controller.promoBannerHelper;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Promo GIC Trade'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ).padding(left: 14, bottom: 16),
        SmartRefresher(
          scrollDirection: Axis.horizontal,
          key: refreshHelper.globalKey,
          controller: refreshHelper.refreshCtrl,
          enablePullDown: false,
          enablePullUp: true,
          onLoading: () => refreshHelper.loadMore(),
          onRefresh: () => refreshHelper.refresh(),
          physics: const BouncingScrollPhysics(),
          footer: CustomFooter(
            height: 24,
            builder: (_, LoadStatus? mode) => mode == LoadStatus.loading
                ? const DefaultShimmer(height: _imageSize, width: _imageSize)
                : const SizedBox(),
          ),
          child: Obx(
            () => ListView.builder(
              itemCount: refreshHelper.itemList.length,
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (ctx, index) {
                if (refreshHelper.itemList.isEmpty) {
                  return const DefaultShimmer(
                    width: _imageSize,
                    height: _imageSize,
                  );
                }
                final currItem = refreshHelper.itemList[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Card(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DefaultImageNetwork(
                        imageUrl: currItem.imagePath,
                        width: _imageSize,
                        height: _imageSize,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currItem.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GicTextStyle.body5.copyWith(
                        color: GicColors.black1,
                      ),
                    ).padding(horizontal: 8),
                  ],
                ).width(180).gestures(
                    onTap: () => controller.getPromoBannerDetail(currItem.id));
              },
            ),
          ),
        ).height(210),
      ],
    );
  }
}
