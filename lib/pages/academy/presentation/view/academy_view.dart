import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/view/class/card_class.dart';
import 'package:gic_mobile/pages/academy/presentation/view/post/post_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/view/faq_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:styled_widget/styled_widget.dart';

class AcademyView extends GetView<AcademyController> {
  const AcademyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'academy.bar'.tr,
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
                  Get.find<AuthTokenService>().isAuthenticated.isTrue
                      ? AcademyRoutes.goToHistories()
                      : Get.toNamed(Routes.login);
                  break;
                case 2:
                  Get.to(
                    () => FaqView(
                      title: 'FAQ Academy'.tr,
                      faqLists: controller.faqLists.toList(),
                    ),
                  );
                  break;
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 1,
                child: Text(
                  'socialTrade.activity'.tr,
                  style: GicTextStyle.caption1.copyWith(
                    color: GicColors.black2,
                  ),
                ),
              ),
              PopupMenuItem(
                value: 2,
                child: Text(
                  'profile.support.faq'.tr,
                  style: GicTextStyle.caption1.copyWith(
                    color: GicColors.black2,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'academy.title'.tr,
            style: GicTextStyle.h5.copyWith(color: GicColors.black1),
          ).width(191).padding(top: 16, left: 16, right: 16),
          const CardClass().height(110),
          const SizedBox(height: 32),
          PostView(
            lists: controller.postBySlugCategoryNews,
            title: 'academy.latestNews'.tr,
            itemCount: 5,
            onTapSeeMore: () {
              AnalyticsHandler.logEvent(name: 'trc_gic_academy_berita');
              controller.onTapShowMore(
                slug: 'news',
                title: 'academy.latestNews'.tr,
              );
            },
          ),
          const SizedBox(height: 16),
          PostView(
            lists: controller.postBySlugCategoryDaily,
            title: 'academy.dailyAnalysis'.tr,
            itemCount: 5,
            onTapSeeMore: () {
              AnalyticsHandler.logEvent(name: 'trc_gic_academy_berita');
              controller.onTapShowMore(
                slug: 'dailies-analysis',
                title: 'academy.dailyAnalysis'.tr,
              );
            },
          ),
          const SizedBox(height: 16),
          PostView(
            lists: controller.postBySlugCategoryWebinar,
            title: 'academy.yourMoney'.tr,
            itemCount: 5,
            onTapSeeMore: () => controller.onTapShowMore(
              slug: 'webinars',
              title: 'academy.yourMoney'.tr,
            ),
          ),
          const SizedBox(height: 32),
          // Obx(
          //   () => _questions(),
          // ),
        ],
      ),
    );
  }
}
