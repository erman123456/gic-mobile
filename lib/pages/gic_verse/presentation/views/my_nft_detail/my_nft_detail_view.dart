import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_detail_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/claim_reward.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/detail_header.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/history_section.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/nft_properties.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/open_position_section.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'balance_detail.dart';

class MyNftDetailView extends GetView<MyNftDetailController> {
  const MyNftDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicVerse.myNftDetail'.tr),
      backgroundColor: GicColors.black5,
      body: SmartRefresher(
        onRefresh: () async => controller.refreshAllData(),
        controller: controller.pageRefreshController,
        child: _buildBody().scrollable(),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        _header().padding(horizontal: 16),
        const SizedBox(height: 16),
        const BalanceDetail().padding(horizontal: 16),
        const SizedBox(height: 24),
        Obx(
          () {
            if (controller.profitClaimItems.isEmpty) {
              return DefaultShimmer(width: 1.sw, height: 100).padding(
                horizontal: 16,
                vertical: 8,
              );
            }

            final bonusList = ClaimBonus(
              title: 'Market Maker Profit',
              yearList: controller.profitClaimYearItems,
              selectedYear: controller.profitClaimYearSelected.value,
              profitList: controller.profitClaimItems,
              onChangeYear: (id) {
                controller.profitClaimItems.clear();
                controller.profitClaimYearSelected.value = id;
                controller.getProfitClaims(
                  idNft: controller.idMyNft,
                  year: id,
                );
              },
              onClaim: (int idYear, int idMonth) {
                controller.claimProfit(
                  idNft: controller.idMyNft,
                  year: idYear,
                  month: idMonth,
                );
              },
            );

            return bonusList;
          },
        ),
        Obx(
          () {
            final detailNft = controller.detailNft.value;
            if (detailNft != null && detailNft.isRarityNormal) {
              return const SizedBox();
            }

            if (controller.specialClaimItems.isEmpty) {
              return DefaultShimmer(width: 1.sw, height: 100).padding(
                horizontal: 16,
                vertical: 8,
              );
            }

            final bonusList = ClaimBonus(
              title: 'Special Reward',
              yearList: controller.specialClaimYearItems,
              selectedYear: controller.specialClaimYearSelected.value,
              profitList: controller.specialClaimItems,
              onChangeYear: (id) {
                controller.getProfitClaims(
                  idNft: controller.idMyNft,
                  year: controller.specialClaimYearSelected.value,
                );
              },
              onClaim: (int idYear, int idMonth) {
                controller.claimSpecial(
                  idNft: controller.idMyNft,
                  year: idYear,
                  month: idMonth,
                );
              },
            ).padding(top: 24);

            return bonusList;

            // if (controller.isLoadingClaimSpecial.isTrue) {
            //   return AbsorbPointer(child: bonusList).opacity(.4);
            // } else {
            //   return bonusList;
            // }
          },
        ),
        const SizedBox(height: 24),
        _positionAndHistoryTab().height(.7.sh),
        const SizedBox(height: 24),
        Obx(() {
          final detailNft = controller.detailNft.value;
          if (detailNft == null) {
            return const DefaultShimmer(height: 64);
          }

          return NftProperties(attributes: detailNft.attributes);
        }),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _header() {
    return Obx(() {
      final data = controller.detailNft.value;

      if (data == null) {
        return DefaultShimmer(height: 128, width: 1.sw);
      }

      return DetailHeader(
        data: data,
        showTransferButton:
            controller.marketStatus.value?.isShowTransfer ?? true,
      );
    });
  }

  Widget _positionAndHistoryTab() {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: TabBar(
            labelColor: GicColors.black,
            tabs: [
              Tab(text: 'gictrade.openPosition'.tr),
              Tab(text: 'wallet.historyTitle'.tr),
            ],
          ),
        ),
        body: const TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: [
            OpenPositionSection(),
            HistorySection(),
          ],
        ),
      ),
    );
  }
}
