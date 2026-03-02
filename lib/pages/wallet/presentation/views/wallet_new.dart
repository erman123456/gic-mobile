import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/home/presentation/views/transaction_card.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/pages/wallet/presentation/views/history_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/dialog_feature_list.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class WalletNew extends GetView<WalletController> {
  const WalletNew({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          _walletContent(),
          Obx(
            () => Visibility(
              visible:
                  controller.userBalance.value?.hasUnclaimedFreeNft ?? false,
              child: DefaultSubmitButton(
                noPadding: true,
                label: 'wallet.claimFreeNft'.tr,
                onTap: () => GicVerseRoutes.goToClaimFreeNft(),
              )
                  .padding(horizontal: 12, vertical: 8)
                  .alignment(Alignment.bottomCenter),
            ),
          ),
        ],
      ),
    );
  }

  Widget _walletContent() {
    return SmartRefresher(
      controller: controller.walletRefreshCtrl,
      onRefresh: () => controller.refreshAll(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              _estimation(),
              _transaction().padding(horizontal: 16, bottom: 16)
            ],
          )
              .decorated(
                image: const DecorationImage(
                  image: AssetImage(Assets.bgOrangeAbstract),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(8),
              )
              .padding(all: 16),
          _assets(),
          const Divider(height: 2, color: GicColors.black4),
          const SizedBox(height: 8),
          Row(
            children: [
              SvgPicture.asset(
                Assets.lIconlyActivity,
                width: 34,
                height: 34,
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              Text(
                'gicVerse.myNft'.tr,
                style: GicTextStyle.caption1.copyWith(color: Colors.white),
              ).padding(left: 12),
              const Spacer(),
              SvgPicture.asset(
                Assets.lIconlyArrowRight2,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ],
          )
              .padding(vertical: 6, horizontal: 8)
              .ripple()
              .gestures(onTap: () => controller.onMyNftTap())
              .decorated(
                color: GicColors.orange1,
                borderRadius: BorderRadius.circular(8),
              )
              .padding(horizontal: 8),
          const Divider(height: 2, color: GicColors.black4),
        ],
      ),
    );
  }

  Widget _estimation() {
    return Obx(() {
      final balance = controller.userBalance.value;

      final idrEstimation = balance?.totalIdrEstimation.toPriceFormat() ?? '0';

      final gictEstimation =
          balance?.totalGictEstimation.toPriceFormat() ?? '0';

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'label.estimated'.tr,
                style: GicTextStyle.caption1.copyWith(color: GicColors.white),
              ),
              Text(
                '$idrEstimation IDR',
                style: GicTextStyle.h4.copyWith(color: GicColors.white),
                overflow: TextOverflow.fade,
                maxLines: 1,
                softWrap: false,
              ).padding(top: 6, bottom: 7),
              Text(
                '≈ $gictEstimation GICT',
                style: GicTextStyle.caption1.copyWith(color: GicColors.white),
              ),
            ],
          ).expanded(),
          const DefaultImageAsset(
            asset: Assets.historyWhite,
            color: GicColors.white,
          ).ripple().gestures(
            onTap: () async {
              AnalyticsHandler.logEvent(name: 'trc_wallet_history');
              Get.to(() => const HistoryView());
              await Utils.delay();
              controller.walletJournalHelper.requestRefresh();
            },
          ),
        ],
      );
    }).padding(all: 16);
  }

  Widget _transaction() {
    final depositLists = <FeatureLists>[
      FeatureLists(
        title: '${'btnDeposit'.tr} IDR',
        subTitle: 'label.subTitleDepositIdr'.tr,
        leading: _icon(Assets.idrImage),
        onTap: () => Get.toNamed(Routes.deposit),
      ),
      FeatureLists(
        title: '${'btnDeposit'.tr} GICT',
        subTitle: 'label.subTitleDepositGict'.tr,
        leading: _icon(Assets.gictCoinImage),
        onTap: () => CryptoTransferRoutes.goToDeposit(iso: 'GICT'),
      ),
      FeatureLists(
        title: '${'btnDeposit'.tr} WGICT',
        subTitle: 'label.subTitleDepositWGict'.tr,
        leading: _icon(Assets.wgictCoinImage),
        onTap: () => CryptoTransferRoutes.goToDeposit(iso: 'WGICT'),
      ),
    ];

    final withdrawLists = <FeatureLists>[
      FeatureLists(
        title: 'btnWithdrawIdr'.tr,
        subTitle: 'label.subTitleWithdrawIdr'.tr,
        leading: _icon(Assets.idrImage),
        onTap: () => Get.toNamed(Routes.withdraw),
      ),
      FeatureLists(
        title: 'btnWithdrawGict'.tr,
        subTitle: 'label.subTitleWithdrawGict'.tr,
        leading: _icon(Assets.gictCoinImage),
        onTap: () => CryptoTransferRoutes.goToWithdraw(iso: 'GICT'),
      ),
      FeatureLists(
        title: '${'btnWithdraw'.tr} WGICT',
        subTitle: 'label.subTitleWithdrawWGict'.tr,
        leading: _icon(Assets.wgictCoinImage),
        onTap: () => CryptoTransferRoutes.goToWithdraw(iso: 'WGICT'),
      ),
    ];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            __card(
              Assets.deposit,
              'btnDeposit'.tr,
            ).gestures(
              onTap: () => UserInfoUtils().nextUserJourney(
                journeyCompleteCallback: () => Get.dialog(
                  DialogFeatureList(lists: depositLists),
                ),
              ),
            ),
            __card(
              Assets.withdraw,
              'btnWithdraw'.tr,
            ).gestures(
              onTap: () => UserInfoUtils().nextUserJourney(
                journeyCompleteCallback: () => Get.dialog(
                  DialogFeatureList(lists: withdrawLists),
                ),
              ),
            ),
          ],
        ).padding(bottom: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            __card(
              Assets.transfer,
              'btnTransfer'.tr,
            ).gestures(
              onTap: () => UserInfoUtils().nextUserJourney(
                journeyCompleteCallback: () => Get.toNamed(Routes.fundTransfer),
              ),
            ),
            __card(
              Assets.exchange,
              'btnExchange'.tr,
            ).gestures(
              onTap: () => UserInfoUtils().nextUserJourney(
                journeyCompleteCallback: () => Get.toNamed(Routes.exchange),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _assets() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Asset Anda',
          style: GicTextStyle.h6,
        ).padding(left: 16, bottom: 4),
        const Divider(height: 1),
        Obx(
          () => ListView.separated(
            itemCount: (controller.assetList.length + 1),
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => const Divider(
              height: 2,
              color: GicColors.black4,
            ),
            itemBuilder: (_, index) {
              if (index == 0) {
                final idr =
                    controller.userBalance.value?.primadaxIdr.toPriceFormat() ??
                        '';

                return Row(
                  children: [
                    const DefaultImageAsset(
                      asset: Assets.idrImage,
                      width: 34,
                      height: 34,
                    ),
                    Text(
                      'Indonesian Rupiah',
                      style: GicTextStyle.caption1,
                    ).padding(left: 12),
                    const Spacer(),
                    Text(
                      '$idr IDR',
                      style: GicTextStyle.h6,
                    ),
                  ],
                ).padding(horizontal: 16, vertical: 10).ripple().gestures(
                      onTap: () => UserInfoUtils().nextUserJourney(
                        journeyCompleteCallback: () =>
                            Get.toNamed(Routes.deposit),
                      ),
                    );
              }

              final currItem = controller.assetList[index - 1];

              return __walletList(
                icon: currItem.icon,
                name: currItem.name,
                rate: currItem.rate,
                change: currItem.change,
                amount: "${currItem.amount.toPriceFormat()} ${currItem.iso}",
                amountToIdr: '≈ ${currItem.idrApproximate.toPriceFormat()} IDR',
                onTap: () {
                  UserInfoUtils().nextUserJourney(
                    journeyCompleteCallback: () =>
                        CryptoTransferRoutes.goToDeposit(iso: currItem.iso),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget __walletList({
    required Widget icon,
    required String name,
    required num rate,
    required String change,
    required String amount,
    required String amountToIdr,
    VoidCallback? onTap,
  }) {
    return Row(
      children: [
        icon,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: GicTextStyle.caption1),
            Row(
              children: [
                Text(
                  rate.toPriceFormat(noDecimal: true),
                  style: GicTextStyle.label.copyWith(color: GicColors.black3),
                ).padding(right: 5),
                Text(
                  change,
                  style: GicTextStyle.label.copyWith(
                    color:
                        change.isNegative() ? GicColors.red : GicColors.green,
                  ),
                ),
              ],
            ),
          ],
        ).padding(left: 12),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(amount, style: GicTextStyle.h6),
            Text(
              amountToIdr,
              style: GicTextStyle.label.copyWith(color: GicColors.black3),
            ),
          ],
        )
      ],
    ).padding(horizontal: 16, vertical: 10).ripple().gestures(onTap: onTap);
  }

  Widget __card(String icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          icon,
          fit: BoxFit.fill,
          width: 20,
          height: 20,
        ).padding(right: 5),
        Text(text, style: GicTextStyle.label),
      ],
    ).width(140.w).height(30.h).card();
  }

  Widget _icon(String iconPath) {
    return Styled.widget(
      child: DefaultImageAsset(
        asset: iconPath,
        width: 32,
        height: 32,
        alignment: Alignment.center,
      ),
    ).padding(all: 6).card(
          color: GicColors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: GicColors.blue1, width: 2.0),
            borderRadius: BorderRadius.circular(8),
          ),
        );
  }
}
