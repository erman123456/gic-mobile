import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';

import 'my_nft_section.dart';

class GicVerseIosView extends GetView<GicVerseController> {
  const GicVerseIosView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: const MyNftSection(),
      // body: Obx(() {
      //   if (controller.selectedTabIndex.value == controller.storeTabIndex) {
      //     return const NftStoreSection();
      //   } else {
      //     return const MyNftSection();
      //   }
      // }),
    );
  }

  DefaultAppBar _buildAppBar() {
    PopupMenuEntry<int> menuItem(int value, String label) {
      return PopupMenuItem(
        value: value,
        child: Text(
          label,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ),
      );
    }

    return DefaultAppBar(
      title: 'GIC Verse'.tr,
      isTransparent: true,
      actions: [
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyFilter,
            width: 15,
            height: 15,
            colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) async {
            final isAuthenticated =
                Get.find<AuthTokenService>().isAuthenticated.value;

            controller.changePage(selectedIndex);
            switch (selectedIndex) {
              case 1:
                controller.selectedTabIndex.value = controller.storeTabIndex;
                break;
              case 2:
                if (!isAuthenticated) {
                  await Get.toNamed(Routes.login);
                  return;
                }

                controller.selectedTabIndex.value = controller.myNftTabIndex;
                break;
              case 3:
                AnalyticsHandler.logEvent(name: 'trc_gic_verse_my_free_nft');

                Get.find<AuthTokenService>().isAuthenticated.isTrue
                    ? GicVerseRoutes.goToMyFreeNft()
                    : Get.toNamed(Routes.login);
                break;

              case 4:
                isAuthenticated
                    ? GicVerseRoutes.goToClaimAllReward()
                    : Get.toNamed(Routes.login);
                break;
            }
          },
          itemBuilder: (_) => [
            // menuItem(1, 'gicVerse.exchangeNft'.tr),
            // menuItem(2, 'gicVerse.myNft'.tr),
            menuItem(3, 'gicVerse.myFreeNft'.tr),
            // menuItem(4, 'gicVerse.claimAllReward.title'.tr),
          ],
        ),
      ],
    );
  }
}
