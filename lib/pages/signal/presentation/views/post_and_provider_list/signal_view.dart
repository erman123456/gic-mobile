import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/post_list.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/provider_followed_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/provider_list.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/view/faq_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';

class SignalView extends GetView<SignalController> {
  const SignalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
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
      title: 'GIC Signal',
      actions: [
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyFilter,
            width: 15,
            height: 15,
            colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) {
            final isAuthenticated =
                Get.find<AuthTokenService>().isAuthenticated.value;
            if (!isAuthenticated) {
              Get.toNamed(Routes.login);
              return;
            }

            switch (selectedIndex) {
              case 1:
                Get.to(() => const ProviderFollowedView());
                break;
              case 2:
                SignalRoutes.goToProviderMaster();
                break;
              case 3:
                Get.to(
                  () => FaqView(
                    title: 'FAQ Signal'.tr,
                    faqLists: controller.faqLists.toList(),
                  ),
                );
                break;
            }
          },
          itemBuilder: (_) => [
            menuItem(1, 'signal.followedList'.tr),
            menuItem(2, 'signal.manageProvider'.tr),
            menuItem(3, 'profile.support.faq'.tr),
          ],
        ),
      ],
    );
  }

  Widget _buildBody() {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: TabBar(
            tabs: [
              Tab(text: 'label.allSignal'.tr),
              Tab(text: 'label.signalProvider'.tr),
            ],
          ),
        ),
        body: const TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: [
            PostList(),
            ProviderList(),
          ],
        ),
      ),
    );
  }
}
