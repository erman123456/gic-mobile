import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/onboarding/domain/entity/slide_item_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum OnboardingEndpoint { getSlides }

class OnboardingRoute implements ApiRouteConfigurable {
  final OnboardingEndpoint endpoint;

  OnboardingRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case OnboardingEndpoint.getSlides:
        return RequestOptions(
          path: '/onboarding',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IOnboardingProvider {
  Future<Either<String?, List<SlideItemEntity>>> getSlides();
}

class OnboardingProvider implements IOnboardingProvider {
  final ApiClientService client;

  OnboardingProvider(this.client);

  @override
  Future<Either<String?, List<SlideItemEntity>>> getSlides() async {
    final res = await client.requestList<SlideItemEntity>(
      route: OnboardingRoute(OnboardingEndpoint.getSlides),
      decodeData: (data) => SlideItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
