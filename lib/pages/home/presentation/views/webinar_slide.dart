import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class WebinarSlide extends GetView<HomeController> {
  const WebinarSlide({Key? key}) : super(key: key);
  static final _itemWidth = 300.w;
  static final _itemHeight = (_itemWidth - 28) / 2;

  @override
  Widget build(BuildContext context) {
    final refreshHelper = controller.webinarHelper;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'label.latestEvents'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ).padding(left: 14, bottom: 16),
        Obx(
          () => SmartRefresher(
            key: refreshHelper.globalKey,
            controller: refreshHelper.refreshCtrl,
            enablePullDown: false,
            enablePullUp: true,
            onLoading: () => refreshHelper.loadMore(),
            onRefresh: () => refreshHelper.refresh(),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            footer: CustomFooter(
              height: 24,
              builder: (_, LoadStatus? mode) => mode == LoadStatus.loading
                  ? DefaultShimmer(height: _itemHeight, width: _itemWidth)
                  : const SizedBox(),
            ),
            child: ListView.builder(
              itemCount: refreshHelper.itemList.length,
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (ctx, index) {
                if (refreshHelper.itemList.isEmpty) {
                  return DefaultShimmer(
                    width: _itemWidth,
                    height: _itemHeight,
                  );
                }

                final currItem = refreshHelper.itemList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DefaultImageNetwork(
                    imageUrl: currItem.imageUrl,
                    fit: BoxFit.cover,
                  ).ripple().gestures(
                      onTap: () => controller.onWebinarTap(currItem.id)),
                ).width(_itemWidth);
              },
            ),
          ).height(_itemHeight),
        ),
      ],
    );
  }
}
