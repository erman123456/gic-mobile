import 'package:auto_size_text/auto_size_text.dart';
import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_controller.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/component/affiliate_component.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/component/bonus_component.dart';
import 'package:gic_mobile/pages/affiliate/presentation/view/component/new_rank_component.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/view/faq_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class AffiliateView extends GetView<AffiliateController> {
  const AffiliateView({Key? key}) : super(key: key);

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
      title: 'affiliate.bar'.tr,
      actions: [
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyVectorPoint3,
            width: 15,
            height: 15,
            colorFilter:
                const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) {
            switch (selectedIndex) {
              case 1:
                Get.to(
                  () => FaqView(
                    title: 'FAQ Affiliate'.tr,
                    faqLists: controller.faqLists.toList(),
                  ),
                );
                break;
            }
          },
          itemBuilder: (_) => [
            menuItem(1, 'profile.support.faq'.tr),
          ],
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 40),
          const DefaultImageAsset(
            asset: Assets.panaIllustGift,
            width: 180,
            height: 180,
          ),
          const SizedBox(height: 24),
          Text(
            'affiliate.title'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h5.copyWith(color: GicColors.black1),
          ).marginOnly(bottom: 12, left: 16, right: 16),
          Text(
            'affiliate.subtitle'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.label.copyWith(color: GicColors.black2),
          ).marginOnly(bottom: 24, left: 16, right: 16),
          Container(
            color: GicColors.black5,
            child: Column(
              children: [
                Text(
                  'affiliate.link'.tr,
                  textAlign: TextAlign.center,
                  style: GicTextStyle.button1.copyWith(color: GicColors.black2),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        UserInfoUtils().referralLink ?? '',
                        textAlign: TextAlign.center,
                        style: GicTextStyle.label
                            .copyWith(color: GicColors.orange1),
                      ).marginOnly(right: 5),
                    ),
                    const Icon(
                      Icons.copy,
                      size: 15,
                    )
                        .paddingSymmetric(horizontal: 8, vertical: 8)
                        .ripple()
                        .gestures(onTap: () {
                      FlutterClipboard.copy(UserInfoUtils().referralLink ?? '');
                      successSnackbar('affiliate.copyUrl'.tr);
                    }),
                  ],
                ),
              ],
            ).padding(vertical: 16),
          ).marginOnly(left: 16, right: 16),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _btnWidget(
                  0,
                  'affiliate.bonus.title'.tr,
                  controller.bonusBtnActive.value,
                ).flexible(flex: 1),
                const SizedBox(width: 16),
                _btnWidget(
                  1,
                  'btnAffiliate'.tr,
                  controller.affiliateBtnActive.value,
                ).flexible(flex: 1),
                const SizedBox(width: 16),
                _btnWidget(
                  2,
                  'affiliate.rank.title'.tr,
                  controller.rankBtnActive.value,
                ).flexible(flex: 1),
              ],
            ),
          ).marginOnly(top: 32, left: 16, right: 16),
          _buildComponent().padding(top: 16, horizontal: 16),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildComponent() {
    return Obx(
      () {
        switch (controller.btnTabIndex.value) {
          case 0:
            return const BonusComponent();
          case 1:
            return const AffiliateComponent();
          case 2:
            return const NewRankComponent();
          default:
            return const SizedBox();
        }
      },
    );
  }

  Widget _btnWidget(int index, String titleText, bool btnActive) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        side: BorderSide(color: btnActive ? GicColors.orange1 : Colors.grey),
        backgroundColor: btnActive ? GicColors.orange1 : GicColors.white,
      ),
      onPressed: () => controller.onChangeButton(index),
      child: AutoSizeText(
        titleText,
        style: GicTextStyle.label
            .copyWith(color: btnActive ? GicColors.white : GicColors.black1),
      ),
    ).width(double.infinity);
  }
}
