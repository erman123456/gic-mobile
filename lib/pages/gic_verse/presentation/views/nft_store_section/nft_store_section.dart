import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/batch_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/nft_store_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/card_expansion_tile.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'nft_item.dart';
import 'user_header.dart';

class NftStoreSection extends GetView<NftStoreController> {
  static const monthInactiveColor = Color(0xff9f9f9f);

  const NftStoreSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() {
          if (controller.tokenService.isAuthenticated.isFalse) {
            return Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'gicVerse.loginBtn'.tr,
                  style: GicTextStyle.body4.copyWith(color: Colors.white),
                ),
                const SizedBox(width: 8),
                SvgPicture.asset(
                  Assets.bIconlyAddUser,
                  width: 14,
                  height: 14,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ],
            )
                .padding(horizontal: 16, vertical: 8)
                .ripple()
                .decorated(
                  color: GicColors.orange1,
                  borderRadius: BorderRadius.circular(4),
                )
                .padding(horizontal: 16, top: 12)
                .gestures(onTap: () => Get.toNamed(Routes.login));
          }

          return const UserHeader();
        }),
        const SizedBox(height: 16),
        _content().expanded(),
      ],
    );
  }

  Widget _content() {
    return Column(
      children: [
        _monthFilter(),
        const SizedBox(height: 16),
        _listItem().flexible(),
      ],
    );
  }

  Widget _monthFilter() {
    return Obx(() {
      final sessions = controller.batchList;

      if (sessions.isEmpty) {
        return const DefaultShimmer().padding(horizontal: 16);
      }

      return ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: sessions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          return Obx(
            () {
              final textColor = controller.selectedSessionIndex.value == i
                  ? GicColors.orange1
                  : monthInactiveColor;
              return Text(
                sessions[i].name,
                style: GicTextStyle.body5.copyWith(color: textColor),
              )
                  .padding(horizontal: 8, vertical: 4)
                  .ripple()
                  .gestures(onTap: () => controller.changeMonth(i));
            },
          );
        },
      );
    }).height(24);
  }

  Widget _listItem() {
    final refreshHelper = controller.nftStoreListHelper;

    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      physics: const ClampingScrollPhysics(),
      enablePullUp: true,
      enablePullDown: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isListEmpty) {
          return PageBlankView(
            title: 'No NFT'.tr,
            subTitle: ''.tr,
            imageSvg: Assets.panaIllustEmpty,
          ).center();
        }

        if (refreshHelper.isFirstLoad.value) {
          return const CircularProgressIndicator().center();
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() {
              final batchDetail = controller.batchDetail.value;
              if (batchDetail == null) {
                return DefaultShimmer(height: 84, width: 1.sw);
              }

              return _batchDetail(batchDetail).padding(horizontal: 16);
            }),
            const SizedBox(height: 24),
            Wrap(
              runSpacing: 8,
              spacing: 8,
              alignment: WrapAlignment.center,
              children: List.generate(refreshHelper.itemList.length, (index) {
                final currItem = refreshHelper.itemList[index];
                return NftItem(
                  showBuyButton:
                      controller.marketStatus.value?.isShowExchange ?? true,
                  currItem: currItem,
                  // onTapBuy: () => GicVerseRoutes.goToPayment(),
                  onTapBuy: currItem.stock <= 0
                      ? null
                      : () => GicVerseRoutes.goToDetail(
                            mmId: currItem.mmId.toString(),
                            idBatch: controller
                                .batchList[
                                    controller.selectedSessionIndex.value]
                                .id
                                .toString(),
                          ),
                  onTapCard: () => GicVerseRoutes.goToDetail(
                    mmId: currItem.mmId.toString(),
                    idBatch: controller
                        .batchList[controller.selectedSessionIndex.value].id
                        .toString(),
                  ),
                );
              }),
            ).padding(bottom: 16),
          ],
        );
      }),
    );
  }

  Widget _batchDetail(BatchDetailEntity data) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              data.name.toUpperCase(),
              style: GicTextStyle.button1.copyWith(color: GicColors.orange1),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(data.batchDetailImages.length, (i) {
                final currList = data.batchDetailImages[i];

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DefaultImageNetwork(
                      imageUrl: currList.image,
                      width: .2.sw,
                      height: .2.sw,
                      showImagePreviewOnTap: true,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DefaultImageNetwork(
                          imageUrl: currList.marketRarity.image,
                          height: 24,
                          width: 24,
                        ),
                        const SizedBox(width: 2),
                        Text(currList.marketRarity.name),
                      ],
                    ),
                  ],
                ).expanded();
              }),
            ),
          ],
        )
            .padding(horizontal: 16, vertical: 12)
            .card(color: GicColors.black5, elevation: 4),
        const SizedBox(height: 12),
        CardExpansionTile(
          title: 'label.philosophy'.tr.toUpperCase(),
          titleTextAlign: TextAlign.center,
          titleColor: GicColors.orange1,
          arrowColor: GicColors.orange1,
          backgroundColor: Colors.transparent,
          children: [
            DefaultHtmlWidget(htmlData: data.philosophy).padding(
              horizontal: 16,
              bottom: 8,
            ),
          ],
        ).card(elevation: 2, color: GicColors.black5),
      ],
    );
  }
}
