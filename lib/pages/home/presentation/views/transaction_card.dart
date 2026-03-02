import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/crypto_transfer_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/dialog_feature_list.dart';
import 'package:styled_widget/styled_widget.dart';

class FeatureLists {
  final String title;
  final String subTitle;
  final Widget leading;
  final VoidCallback onTap;

  FeatureLists({
    required this.title,
    required this.subTitle,
    required this.leading,
    required this.onTap,
  });
}

class TransactionCard extends GetView<WalletController> {
  const TransactionCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final depositLists = <FeatureLists>[
      FeatureLists(
        title: '${'btnDeposit'.tr} IDR',
        subTitle: 'label.subTitleDepositIdr'.tr,
        leading: dialogIcon(Assets.idrImage),
        onTap: () => Get.toNamed(Routes.deposit),
      ),
      FeatureLists(
        title: '${'btnDeposit'.tr} GICT',
        subTitle: 'label.subTitleDepositGict'.tr,
        leading: dialogIcon(Assets.gictCoinImage),
        onTap: () => CryptoTransferRoutes.goToDeposit(iso: 'GICT'),
      ),
      FeatureLists(
        title: '${'btnDeposit'.tr} WGICT',
        subTitle: 'label.subTitleDepositWGict'.tr,
        leading: dialogIcon(Assets.wgictCoinImage),
        onTap: () => CryptoTransferRoutes.goToDeposit(iso: 'WGICT'),
      ),
    ];

    final withdrawLists = <FeatureLists>[
      FeatureLists(
        title: 'btnWithdrawIdr'.tr,
        subTitle: 'label.subTitleWithdrawIdr'.tr,
        leading: dialogIcon(Assets.idrImage),
        onTap: () => Get.toNamed(Routes.withdraw),
      ),
      FeatureLists(
        title: 'btnWithdrawGict'.tr,
        subTitle: 'label.subTitleWithdrawGict'.tr,
        leading: dialogIcon(Assets.gictCoinImage),
        onTap: () => CryptoTransferRoutes.goToWithdraw(iso: 'GICT'),
      ),
      FeatureLists(
        title: '${'btnWithdraw'.tr} WGICT',
        subTitle: 'label.subTitleWithdrawWGict'.tr,
        leading: dialogIcon(Assets.wgictCoinImage),
        onTap: () => CryptoTransferRoutes.goToWithdraw(iso: 'WGICT'),
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        circleIcon(
          label: 'btnDeposit'.tr,
          svgIconAsset: Assets.deposit,
          onTap: () => UserInfoUtils().nextUserJourney(
            journeyCompleteCallback: () => Get.dialog(
              DialogFeatureList(lists: depositLists),
            ),
          ),
        ),
        circleIcon(
          label: 'btnWithdraw'.tr,
          svgIconAsset: Assets.withdraw,
          onTap: () => UserInfoUtils().nextUserJourney(
            journeyCompleteCallback: () => Get.dialog(
              DialogFeatureList(lists: withdrawLists),
            ),
          ),
        ),
        circleIcon(
          label: 'cryptoTransfer.title'.tr,
          svgIconAsset: Assets.transfer,
          onTap: () => UserInfoUtils().nextUserJourney(
            journeyCompleteCallback: () => Get.toNamed(Routes.fundTransfer),
          ),
        ),
        circleIcon(
          label: 'exchange.title'.tr,
          svgIconAsset: Assets.exchange,
          onTap: () => UserInfoUtils().nextUserJourney(
            journeyCompleteCallback: () => Get.toNamed(Routes.exchange),
          ),
        ),
      ],
    ).padding(vertical: 12).card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimens.borderRadius),
          ),
        );
  }

  Widget dialogIcon(String iconPath) {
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

  Widget circleIcon({
    required String label,
    required String svgIconAsset,
    required VoidCallback? onTap,
  }) {
    return Column(
      children: [
        SvgPicture.asset(
          svgIconAsset,
          width: 21.r,
          height: 21.r,
        )
            .padding(all: 7.r)
            .backgroundColor(GicColors.deepOrange)
            .clipOval()
            .padding(bottom: 8),
        Text(
          label,
          style: GicTextStyle.body4.copyWith(color: GicColors.black1),
        ),
      ],
    ).ripple(enable: onTap != null).gestures(onTap: onTap);
  }
}
