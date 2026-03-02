import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:gic_mobile/pages/onboarding/presentation/views/slide_item.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:gic_mobile/shared/widget/slide_indicator.dart';
import 'package:gic_mobile/shared/widget/swipe_to_refresh_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SwipeToRefreshWidget(
      onRefresh: () => controller.getSlides(),
      child: Scaffold(
        body: SafeArea(
          child: Stack(children: [
            Center(child: _buildBody()),
            Obx(
              () => Visibility(
                visible: controller.isLoadingSlideData.isFalse &&
                    controller.slideLastIndex != -1 &&
                    controller.slideLastIndex != controller.currSlide.value,
                child: TextButton(
                  key: const ValueKey('btnSkip'),
                  onPressed: () =>
                      controller.slideTo(controller.slideLastIndex),
                  child: Text(
                    'btnSkip'.tr,
                    style: GicTextStyle.h5.copyWith(color: GicColors.black3),
                  ),
                )
                    .alignment(Alignment.topRight)
                    .marginOnly(top: 12.h, right: 24.w),
              ),
            )
          ]),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final slides = controller.slideList
          .map(
            (element) => SlideItem(
              svgPath: element.image,
              title: element.title,
              content: element.body,
            ),
          )
          .toList();

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Styled.widget(
            child: PageView(
              controller: controller.slideCtrl,
              onPageChanged: (index) => controller.currSlide.value = index,
              children: slides,
            ).height(360.r).paddingOnly(top: 82.h),
          ),
          Obx(
            () => SlideIndicator(
              itemCount: slides.length,
              active: controller.currSlide.value,
            ),
          ),
          SizedBox(height: 34.h),
          Obx(() {
            if (controller.isLoadingSlideData.isTrue) {
              return GicOutlineButton(
                label: 'btnNext'.tr,
                onTap: null,
              ).width(125.w);
            }
            if (controller.slideLastIndex == controller.currSlide.value) {
              return GicOutlineButton(
                key: const ValueKey('btnStart'),
                label: 'btnStart'.tr,
                onTap: () => controller.nextPage(),
              ).width(100.w);
            }
            return GicOutlineButton(
              label: 'btnNext'.tr,
              onTap: () => controller.nextSlide(),
            ).width(125.w);
          }),
        ],
      );
    });
  }
}
