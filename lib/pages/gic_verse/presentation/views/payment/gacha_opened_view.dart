import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/nft_store_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/payment_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button_with_icon.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class GachaOpenedView extends GetView<PaymentController> {
  const GachaOpenedView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final idRarity = controller.buyMarketNft.value?.rarity.id;
    if (idRarity != 0) {
      Future.delayed(Duration.zero, () => controller.showGachaPreview());
    }
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: const DefaultAppBar(title: 'Gacha NFT', hideBackButton: true),
        body: buildBody(),
        bottomNavigationBar: DefaultButtonWithIcon(
          svgAssets: Assets.lIconlyActivity,
          label: 'My NFT'.tr,
          onTap: () async {
            Get.until(ModalRoute.withName(GicVerseRoutes.main));

            Utils.isControllerRegisteredThen<GicVerseController>(
              (ctrl) => ctrl.selectedTabIndex.value = ctrl.myNftTabIndex,
            );

            await Utils.delay();

            Utils.isControllerRegisteredThen<MyNftController>(
              (ctrl) => ctrl.myNftListHelper.requestRefresh(),
            );

            Utils.isControllerRegisteredThen<NftStoreController>(
              (ctrl) => ctrl.nftStoreListHelper.refresh(),
            );
          },
        ).padding(bottom: 8),
      ),
    );
  }

  Widget buildBody() {
    return Obx(() {
      final data = controller.buyMarketNft.value;
      if (data == null) {
        return const Center(child: CircularProgressIndicator());
      }

      final visible = data.rarity.id != 0;
      return [
        DefaultImageNetwork(
          imageUrl: data.image,
          width: 244,
          height: 244,
        ),
        Text(data.name, style: GicTextStyle.h5).padding(top: 20, bottom: 3),
        Visibility(
          visible: visible,
          child: [
            DefaultImageNetwork(
              imageUrl: data.rarity.image,
              width: 24,
              height: 24,
            ),
            Text(
              data.rarity.name,
              style: GicTextStyle.body5.copyWith(color: GicColors.orange1),
            ),
          ].toColumn(),
        ),
        _descriptionRarity(data).padding(top: 10, horizontal: 70),
      ].toColumn(mainAxisSize: MainAxisSize.min).center();
    });
  }

  Widget _descriptionRarity(MyNftEntity data) {
    String section1;
    String section2;
    if (data.rarity.id == 1) {
      section1 = "gicVerse.gachaOpened.rare.section1".tr;
      section2 = "gicVerse.gachaOpened.rare.section2".tr;
    } else if (data.rarity.id == 2) {
      section1 = "gicVerse.gachaOpened.rare.section1".tr;
      section2 = "gicVerse.gachaOpened.rare.section2".tr;
    } else if (data.rarity.id == 3) {
      section1 = "gicVerse.gachaOpened.legendary.section1".tr;
      section2 = "gicVerse.gachaOpened.legendary.section2".tr;
    } else {
      section1 = "gicVerse.gachaOpened.nothing.section1".tr;
      section2 = "gicVerse.gachaOpened.nothing.section2".tr;
    }
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: section1,
        style: GicTextStyle.body1,
        children: [
          TextSpan(
            text: ' ${data.rarity.name} ',
            style: GicTextStyle.body1.copyWith(color: GicColors.orange1),
          ),
          TextSpan(
            text: section2,
            style: GicTextStyle.body1.copyWith(
              color: data.rarity.id == 0 ? GicColors.orange1 : GicColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
