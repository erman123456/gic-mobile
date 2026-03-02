import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/home/presentation/views/asset_estimate_card.dart';
import 'package:gic_mobile/pages/home/presentation/views/call_to_action_image.dart';
import 'package:gic_mobile/pages/home/presentation/views/gic_feature.dart';
import 'package:gic_mobile/pages/home/presentation/views/latest_news.dart';
import 'package:gic_mobile/pages/home/presentation/views/promo_gic_trade.dart';
import 'package:gic_mobile/pages/home/presentation/views/signal_list.dart';
import 'package:gic_mobile/pages/home/presentation/views/transaction_card.dart';
import 'package:gic_mobile/pages/home/presentation/views/user_status_info.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:onboarding_overlay/onboarding_overlay.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'forex_calendar.dart';
import 'social_trade_master_list.dart';
import 'webinar_slide.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  static const walletManagerHeight = 148.0;

  @override
  Widget build(BuildContext context) {
    final appBarPadding = Get.mediaQuery.padding.top;

    return Onboarding(
      key: controller.onboardingKey,
      steps: controller.getOnboardingStep(),
      onChanged: (i) {
        // entah napa ini initial "i" = -1
        controller.onboardingCurrentIndex.value = (i + 1);
      },
      onEnd: (_) => controller.onOnboardingEnd(),
      child: Scaffold(
        key: controller.scaffoldKey,
        body: SmartRefresher(
          controller: controller.refreshCtrl,
          onRefresh: () => controller.loadContent(),
          enablePullDown: true,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    const DefaultImageAsset(
                      asset: Assets.bgOrangeAbstract,
                      boxFit: BoxFit.fill,
                      width: double.infinity,
                      height: 180,
                    ).clipRRect(bottomLeft: 8, bottomRight: 8),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(
                          () => AssetEstimateCard(
                            currentBalance: controller.assetsApproximate.value
                                ?.toPriceFormat(useTwoDigit: true),
                          ),
                        ).padding(all: 16),
                        const TransactionCard().padding(horizontal: 16),
                      ],
                    ).padding(top: appBarPadding),
                  ],
                ),
                const UserStatusInfo(),
                const GicFeature().padding(all: 16),
                // const CallToAction().padding(all: 16),
                const CallToActionImage().padding(all: 16),
                divider(),
                Obx(
                  () => Visibility(
                    visible: controller.webinarHelper.itemList.isNotEmpty,
                    child: Column(
                      children: [
                        const WebinarSlide().padding(top: 8, bottom: 16),
                        divider(),
                      ],
                    ),
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: controller.promoBannerHelper.itemList.isNotEmpty,
                    child: Column(
                      children: [
                        const PromoGicTrade().padding(top: 8, bottom: 8),
                        divider(),
                      ],
                    ),
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: controller.listSignalProvider.isNotEmpty,
                    child: Column(
                      children: [
                        const SignalProviderList().padding(bottom: 8),
                        divider(),
                      ],
                    ),
                  ),
                ),
                const SocialTradeMasterList().padding(bottom: 16),
                divider(),
                const LatestNews().padding(bottom: 16),
                divider(),
                const ForexCalendar().padding(bottom: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget divider() => const Divider(thickness: 6);
}
