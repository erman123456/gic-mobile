import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:styled_widget/styled_widget.dart';

class ShareProfileProviderView extends StatelessWidget {
  final ProviderDetailEntity? data;

  const ShareProfileProviderView({required this.data, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody().safeArea().padding(all: 16),
    );
  }

  Widget _buildBody() {
    return [
      Transform.scale(
        scale: 14,
        child: const CircleAvatar(
          radius: 20,
          backgroundColor: GicColors.deepOrange,
        ),
      ).center().padding(bottom: 50),
      Transform.scale(
        scaleX: 1.1,
        scaleY: 1,
        child: SvgPicture.asset(
          Assets.signalShareBg,
        ),
      ),
      const DefaultImageAsset(
        asset: Assets.gic,
        width: 50,
        height: 50,
      ),
      column().padding(top: 80)
    ].toStack();
  }

  Widget column() {
    return [
      _icon(),
      _profile().padding(vertical: 20),
      _historyValue(),
    ].toColumn();
  }

  Widget _icon() {
    return [
      const DefaultImageAsset(
        asset: Assets.signalShareProvider,
        width: 250,
        height: 250,
        boxFit: BoxFit.fitWidth,
      ).padding(bottom: 14),
      Text(
        'Yuk Trading & Hasilkan cuan! Ikuti Signal Provider dari GICTrade!',
        style: GicTextStyle.h6,
        textAlign: TextAlign.center,
      ),
    ].toColumn(mainAxisAlignment: MainAxisAlignment.center);
  }

  Widget _profile() {
    return [
      DefaultImageNetwork(
        imageUrl: data!.displayImage,
        width: 40,
        height: 40,
        fit: BoxFit.cover,
      ),
      [
        const DefaultImageAsset(
          asset: Assets.signalShareRibbon,
          width: 180,
        ),
        Text(
          data!.name,
          style: GicTextStyle.h6.copyWith(color: GicColors.white),
        ).center(),
      ].toStack(alignment: AlignmentDirectional.center).center(),
      QrImage(
        data: "1234567890",
        version: QrVersions.auto,
        size: 50.0,
      ).gestures(
        onTap: () => Get.dialog(
          QrImage(
            data: "1234567890",
            version: QrVersions.auto,
            size: 200,
          ).center().padding(vertical: 100),
          barrierColor: GicColors.white,
        ),
      )
      // DefaultImageNetwork(
      //   imageUrl: data!.displayImage,
      //   width: 40,
      //   height: 40,
      //   fit: BoxFit.cover,
      // ),
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceAround);
  }

  Widget _historyValue() {
    return [
      __card('signal.total'.tr, data!.signal, GicColors.green),
      __card('label.type'.tr, data!.signalProviderType, GicColors.black1),
      __card('signal.subscribeFee'.tr, '${data!.subscriberCharge} GICT',
          GicColors.black1),
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceAround);
  }

  Widget __card(title, value, color) {
    return [
      Text(title, style: GicTextStyle.body2).padding(bottom: 5),
      Text(
        '$value',
        style: GicTextStyle.body2.copyWith(color: color),
      ),
    ]
        .toColumn(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween)
        .padding(all: 5)
        .width(105)
        .height(70)
        .card(elevation: 2);
  }
}
