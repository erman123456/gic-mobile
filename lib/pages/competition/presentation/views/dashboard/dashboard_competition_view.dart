import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/dashboard_controller.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/swipe_to_refresh_widget.dart';
import 'package:styled_widget/styled_widget.dart';

import 'banner_card.dart';
import 'list_card_competition.dart';

class DashboardCompetitionView extends GetView<DashboardController> {
  const DashboardCompetitionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'competition.join.title'.tr,
        actions: [
          DefaultAppBar.actionButton(
            svgPath: Assets.history,
            size: 24,
            onTap: () => CompetitionRoutes.goToHistory(),
          ),
        ],
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    return SwipeToRefreshWidget(
      onRefresh: () => controller.getCompetitionList(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
            if (controller.isLoading.isTrue) {
              return const DefaultShimmer(height: 180);
            }

            if (controller.competitionList.isEmpty) {
              return const SizedBox();
            }

            return BannerCard(data: controller.competitionList[0]);
          }),
          Obx(() {
            if (controller.isLoading.isTrue) {
              return ListView.builder(
                itemCount: 5,
                itemBuilder: (_, __) => const DefaultShimmer(height: 72)
                    .padding(vertical: 16, horizontal: 16),
              );
            }

            if (controller.competitionList.isEmpty) {
              return PageBlankView(
                title: 'competition.history.emptyTitle'.tr,
                subTitle: 'competition.dashboard.emptyBody'.tr,
                imageSvg: Assets.panaIllustInvestmentData,
              )
                  .backgroundColor(Colors.white.withOpacity(.5))
                  .decorated(
                    image: const DecorationImage(
                      image: AssetImage(Assets.bgListCompetitionCard),
                      fit: BoxFit.contain,
                    ),
                  )
                  .center();
            }

            return ListCardCompetition(
              listCompetition: controller.competitionList.skip(1).toList(),
            );
          }).expanded(),
        ],
      ),
    );
  }
}
