import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/onboarding/domain/entity/slide_item_entity.dart';

import 'onboarding_provider.dart';

abstract class IOnboardingRepository {
  Future<Either<String?, List<SlideItemEntity>>> getSlides();
}

class OnboardingRepository implements IOnboardingRepository {
  final IOnboardingProvider onboardingProvider;

  OnboardingRepository(
    this.onboardingProvider,
  );

  @override
  Future<Either<String?, List<SlideItemEntity>>> getSlides() async {
    return onboardingProvider.getSlides();
  }
}
