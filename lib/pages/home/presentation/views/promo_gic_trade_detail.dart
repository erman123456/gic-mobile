import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class PromoGicTradeDetail extends GetView<HomeController> {
  const PromoGicTradeDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Promo GIC Trade Detail'.tr),
      body: _buildBody().padding(all: 16),
    );
  }

  Widget _buildBody() {
    final imagePath = controller.promoImagePath.value;
    final title = controller.promoTitle.value;
    final description = controller.promoDescription.value;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultImageNetwork(
          imageUrl: imagePath,
          fit: BoxFit.cover,
        ),
        Text(
          title,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ).marginOnly(top: 16),
        Text(
          description,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black1),
        ).marginOnly(top: 16),
      ],
    );
  }
}
