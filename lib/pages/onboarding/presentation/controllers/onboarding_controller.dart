import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/onboarding/data/onboarding_repository.dart';
import 'package:gic_mobile/pages/onboarding/domain/entity/slide_item_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/connectivity_check_service.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class OnboardingController extends GetxController {
  final isLoadingSlideData = true.obs;

  final slideDuration = const Duration(milliseconds: 300);
  final slideCurve = Curves.easeOut;

  final slideCtrl = PageController();
  final currSlide = 0.obs;

  int get slideSize => slideList.length;

  int get slideLastIndex => slideSize - 1;

  final slideList = <SlideItemEntity>[].obs;

  final IOnboardingRepository repo;

  OnboardingController(this.repo);

  @override
  void onInit() async {
    super.onInit();

    if (await ConnectivityCheckService.isNoConnection()) {
      // tunggu back baru lanjut getSlides
      await Get.toNamed(Routes.noConnection);
    }

    getSlides();
  }

  Future<void> getSlides() async {
    isLoadingSlideData.value = true;
    final res = await repo.getSlides();
    isLoadingSlideData.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => slideList.value = r,
    );
  }

  void nextSlide() {
    slideCtrl.nextPage(duration: slideDuration, curve: slideCurve);
  }

  void slideTo(int pageIndex) {
    slideCtrl.animateToPage(
      pageIndex,
      duration: slideDuration,
      curve: slideCurve,
    );
  }

  Future<void> nextPage() async {
    Get.offAllNamed(Routes.main);
  }
}
