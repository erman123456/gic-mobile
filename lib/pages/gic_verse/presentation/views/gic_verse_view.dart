import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_section.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/transfer_nft/bottom_sheet_menu_more.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';

import 'nft_store_section/nft_store_section.dart';

class GicVerseView extends GetView<GicVerseController> {
  const GicVerseView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Get.theme.copyWith(
        bottomSheetTheme: Get.theme.bottomSheetTheme
            .copyWith(backgroundColor: Colors.transparent),
      ),
      child: Scaffold(
        appBar: DefaultAppBar(title: 'GIC Verse'.tr, isTransparent: true),
        body: Obx(() {
          if (controller.selectedTabIndex.value == controller.storeTabIndex) {
            return const NftStoreSection();
          } else {
            return const MyNftSection();
          }
        }),
        bottomNavigationBar: _buildBottomNavbar(),
        bottomSheet: Obx(
          () => AnimatedSlide(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            offset: Offset(0, controller.isBtnNavBarActive.isTrue ? 0 : 1),
            child: const BottomSheetMenuMore(),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavbar() {
    return Obx(
      () {
        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: controller.selectedTabIndex.value,
          selectedItemColor: GicColors.orange1,
          unselectedItemColor: GicColors.black3,
          onTap: controller.changePage,
          elevation: 0,
          backgroundColor: GicColors.white,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.lIconlyBag,
                colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
              ),
              activeIcon: SvgPicture.asset(
                Assets.lIconlyBag,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
              tooltip: 'gicVerse.exchangeNft'.tr,
              label: 'gicVerse.exchangeNft'.tr,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.lIconlyActivity,
                colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
              ),
              activeIcon: SvgPicture.asset(
                Assets.lIconlyActivity,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
              tooltip: 'gicVerse.myNft'.tr,
              label: 'gicVerse.myNft'.tr,
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.lIconlyMoreCircle,
                colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
              ),
              activeIcon: SvgPicture.asset(
                Assets.lIconlyMoreCircle,
                colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
              ),
              tooltip: 'More'.tr,
              label: 'More'.tr,
            ),
          ],
        );
      },
    );
  }
}
