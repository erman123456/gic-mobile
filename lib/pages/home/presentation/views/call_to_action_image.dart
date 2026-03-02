import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/slide_indicator.dart';
import 'package:styled_widget/styled_widget.dart';

class CallToActionImage extends GetView<HomeController> {
  const CallToActionImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final ctaSlides = controller.listCta.toList();
      if (controller.isLoadingCta.isTrue) {
        return const DefaultShimmer()
            .aspectRatio(aspectRatio: 3 / 1)
            .clipRRect(all: 8);
      }

      if (ctaSlides.isEmpty) {
        return const SizedBox();
      }

      final slides = controller.listCta
          .map(
            (item) => DefaultImageNetwork(
              imageUrl: item.image,
              fit: BoxFit.cover,
            ).gestures(onTap: () => controller.onCallToActionTap(item)),
          )
          .toList();

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PageView(
            controller: controller.ctaSlideCtrl,
            onPageChanged: (index) => controller.currCtaSlide.value = index,
            children: slides,
          ).aspectRatio(aspectRatio: 3 / 1).clipRRect(all: 12),
          const SizedBox(height: 8),
          Obx(
            () => Visibility(
              visible: controller.listCta.length > 1,
              child: SlideIndicator(
                itemCount: controller.listCta.length,
                active: controller.currCtaSlide.value,
              ),
            ),
          ),
        ],
      );
    });
  }
}
