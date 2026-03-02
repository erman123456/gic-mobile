import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/home/presentation/views/home_view.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';
import 'package:gic_mobile/pages/notification/presentation/views/notification_view.dart';
import 'package:gic_mobile/pages/profile/presentation/views/profile_view.dart';
import 'package:gic_mobile/pages/wallet/presentation/views/wallet_new.dart';
import 'package:badges/badges.dart' as badges;

class MainView extends GetView<MainController> {
  final navbarTopBorder = const BoxDecoration(
      border: Border(top: BorderSide(color: GicColors.black5)));

  const MainView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => controller.canPop(),
      child: Scaffold(
        body: _buildBody(),
        bottomNavigationBar: Container(
          decoration: navbarTopBorder,
          child: _buildNavbar(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(
      () {
        // return IndexedStack(
        //   index: controller.selectedIndex.value,
        //   children: const [
        //     HomeView(),
        //     WalletNew(),
        //     NotificationView(),
        //     ProfileView(),
        //   ],
        // );

        switch (controller.selectedIndex.value) {
          case 0:
            return const HomeView();
          case 1:
            return const WalletNew();
          case 2:
            return const NotificationView();
          case 3:
            return const ProfileView();
          default:
            return const SizedBox();
        }
      },
    );
  }

  Widget _buildNavbar() {
    return Obx(
      () => BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: controller.selectedIndex.value,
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
              Assets.lIconlyHome,
              colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              Assets.bIconlyHome,
              colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            ),
            tooltip: 'home.nav.home'.tr,
            label: 'home.nav.home'.tr,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.lIconlyWallet,
              colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              Assets.bIconlyWallet,
              colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            ),
            tooltip: 'home.nav.wallet'.tr,
            label: 'home.nav.wallet'.tr,
          ),
          BottomNavigationBarItem(
            icon: Obx(
              () => _notificationBadge(
                showBadge: controller.notificationIsActive.value,
                child: SvgPicture.asset(
                  Assets.lIconlyNotification,
                  colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
                ),
              ),
            ),
            activeIcon: Obx(
              () => _notificationBadge(
                showBadge: controller.notificationIsActive.value,
                child: SvgPicture.asset(
                  Assets.bIconlyNotification,
                  colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                ),
              ),
            ),
            tooltip: 'home.nav.notification'.tr,
            label: 'home.nav.notification'.tr,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.lIconlyProfile,
              colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              Assets.bIconlyProfile,
              colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            ),
            tooltip: 'home.nav.account'.tr,
            label: 'home.nav.account'.tr,
          ),
        ],
      ),
    );
  }

  // Widget _notificationBadge({required Widget child, required bool showBadge}) {
  //   return Badge(
  //     padding: const EdgeInsets.all(3),
  //     backgroundColor: showBadge ? GicColors.red : Colors.transparent,
  //     alignment: AlignmentDirectional.topEnd,
  //     child: child,
  //   );
  // }

  Widget _notificationBadge({required Widget child, required bool showBadge}) {
    return badges.Badge(
      badgeStyle: const badges.BadgeStyle(badgeColor: GicColors.red),
      showBadge: showBadge,
      position: badges.BadgePosition.topEnd(top: -4, end: -4),
      child: child,
    );
  }
}
