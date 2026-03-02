import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/detail_controller.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

import 'competition_account_card.dart';
import 'competition_banner.dart';
import 'leader_board_widget.dart';
import 'prizes_widget.dart';

class DetailCompetitionView extends GetView<DetailController> {
  const DetailCompetitionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'competition.join.title'.tr,
        actions: [
          SvgPicture.asset(
            Assets.bulkIconlySend,
            colorFilter: const ColorFilter.mode(GicColors.productTelegram, BlendMode.srcIn),
            width: 21,
            height: 21,
          )
              .marginSymmetric(horizontal: 10)
              .ripple()
              .gestures(onTap: () => Utils.openUrl("https://t.me/GICTrade")),
        ],
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    return RefreshIndicator(
      onRefresh: () => controller.loadData(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: [
          Obx(
            () {
              final dataValue = controller.competitionBanner.value;
              if (dataValue == null) {
                return const DefaultShimmer(
                  height: 230,
                  width: double.infinity,
                );
              }
              return CompetitionBanner(
                dataValue: dataValue,
                onTapJoin: () => controller.onTapJoin(),
              );
            },
          ),
          TncWidget(
            labels: [
              '* ${'competition.join.tnc.section2'.tr}',
            ],
            onTaps: [() => controller.onTapShowTerms()],
          ).padding(all: 8),
          const SizedBox(height: 8),
          Obx(
            () {
              final dataValue = controller.prizes;
              if (dataValue.isEmpty) {
                return const DefaultShimmer(
                  height: 130,
                  width: double.infinity,
                );
              }
              return PrizesWidget(dataValue: dataValue);
            },
          ),
          const SizedBox(height: 16),
          Obx(
            () {
              if (controller.isLoadingMyAccount.value == null) {
                return const SizedBox();
              }

              final dataValue = controller.myAccount.value;
              if (dataValue == null) {
                return const DefaultShimmer(
                  height: 130,
                  width: double.infinity,
                );
              }
              return CompetitionAccountCard(dataValue: dataValue);
            },
          ),
          const SizedBox(height: 16),
          Obx(
            () {
              if (controller.isLoadingLeaderboard.value) {
                return const DefaultShimmer(
                  height: 100,
                  width: double.infinity,
                );
              }

              return controller.leaderBoardList.isEmpty
                  ? blankPage()
                  : LeaderBoardWidget(
                      key: controller.leaderboardKey,
                      dataValue: controller.leaderBoardList,
                    );
            },
          ),
        ]
            .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
            .padding(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget blankPage() {
    return [
      Text(
        'competition.leaderboard'.tr,
        style: GicTextStyle.h6,
      ),
      PageBlankView(
        key: controller.leaderboardKey,
        title: 'competition.pageBlank.title'.tr,
        subTitle: 'competition.pageBlank.subTitle'.tr,
        imageSvg: Assets.panaIllustMarketLaunch,
      ).padding(vertical: 32)
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }
}
