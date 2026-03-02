import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class MyNftSection extends GetView<MyNftController> {
  const MyNftSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildBody();
  }

  Column _buildBody() {
    return Column(
      children: [
        const SizedBox(height: 8),
        [
          Text(
            'gicVerse.totalNft'.tr,
            style: GicTextStyle.body4,
          ),
          const SizedBox(width: 4),
          Obx(() {
            final counts = controller.myNftCounts.value;
            if (counts == null) {
              return const DefaultShimmer(width: 24, height: 16);
            }

            return Text(
              counts.toString(),
              style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
            );
          }),
        ]
            .toRow(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
            )
            .padding(horizontal: 16, vertical: 8),
        _listMyNft().flexible(),
      ],
    );
  }

  Widget _listMyNft() {
    final refreshHelper = controller.myNftListHelper;

    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isListEmpty) {
          return Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PageBlankView(
                title: 'gicVerse.myNft.empty'.tr,
                subTitle: ''.tr,
                imageSvg: Assets.panaIllustEmpty,
              ),
              SizedBox(height: .05.sh),
              Visibility(
                visible: Platform.isAndroid,
                child: Text(
                  'label.buyNow'.tr,
                  style: GicTextStyle.h5.copyWith(color: Colors.white),
                )
                    .padding(vertical: 12, horizontal: 24)
                    .ripple()
                    .gestures(
                      onTap: () =>
                          Utils.isControllerRegisteredThen<GicVerseController>(
                        (ctrl) =>
                            ctrl.selectedTabIndex.value = ctrl.storeTabIndex,
                      ),
                    )
                    .decorated(
                      color: GicColors.orange1,
                      borderRadius: BorderRadius.circular(4),
                    ),
              ),
            ],
          );
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, index) {
            final currItem = refreshHelper.itemList[index];

            return _itemNft(currItem);
          },
        );
      }),
    );
  }

  Widget _itemNft(MyNftEntity currItem) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DefaultImageNetwork(
          imageUrl: currItem.image,
          width: 82,
          height: 82,
        ).clipRRect(all: 8),
        [
          // content
          const SizedBox(height: 4),
          Text(currItem.name, style: GicTextStyle.body1),
          Text(currItem.batch.name, style: GicTextStyle.body3),
          const Spacer(),
          [
            // bottom item
            Visibility(
              visible: !currItem.isRarityNormal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultImageNetwork(
                    imageUrl: currItem.rarity.image,
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(currItem.rarity.name, style: GicTextStyle.body5),
                ],
              ),
            ),
            const Spacer(),
            [
              Text(
                'Details',
                style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
              ),
              SvgPicture.asset(
                Assets.lIconlyArrowRight2,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
            ].toRow(mainAxisSize: MainAxisSize.min),
          ] // END bottom item
              .toRow(mainAxisSize: MainAxisSize.min),
          const SizedBox(height: 4),
        ] // END content
            .toColumn(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
            )
            .padding(horizontal: 8)
            .flexible(),
      ],
    )
        .ripple()
        .gestures(
          onTap: () => GicVerseRoutes.goToMyNft(
            idMyNft: currItem.id.toString(),
          ),
        )
        .decorated(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.2),
                blurRadius: 4.0,
              ),
            ])
        .constrained(
          height: 82,
          width: 1.sw,
        )
        .padding(vertical: 4, horizontal: 16);
  }
}
