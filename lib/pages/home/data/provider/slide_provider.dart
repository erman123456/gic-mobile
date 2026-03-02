import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/home/domain/entity/promo_banner_detail_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/promo_banner_entity.dart';
import 'package:gic_mobile/pages/home/domain/entity/slide_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum SlideEndpoint {
  getNews,
  getWebinar,
  getDailyAnalysis,
  getPromoBanner,
  getPromoBannerDetail,
}

class SlideRoute implements ApiRouteConfigurable {
  final SlideEndpoint endpoint;
  final int param;

  SlideRoute(this.endpoint, {this.param = 0});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case SlideEndpoint.getNews:
        return RequestOptions(
          path: '/journal/news/posts',
          method: ApiMethod.get,
        );

      case SlideEndpoint.getWebinar:
        return RequestOptions(
          path: '/webinars',
          method: ApiMethod.get,
          extra: noAuth,
        );

      case SlideEndpoint.getDailyAnalysis:
        return RequestOptions(
          path: '/journal/dailies-analysis/posts',
          method: ApiMethod.get,
        );

      case SlideEndpoint.getPromoBanner:
        return RequestOptions(
          path: '/promo',
          method: ApiMethod.get,
        );
      case SlideEndpoint.getPromoBannerDetail:
        return RequestOptions(
          path: '/promo/$param',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class ISlideProvider {
  Future<Either<String?, List<SlideItem>>> getNews({
    int page,
    int limit,
  });

  Future<Either<String?, List<SlideItem>>> getWebinar({
    int page,
    int limit,
  });

  Future<Either<String?, List<SlideItem>>> getDailyAnalysis({
    int page,
    int limit,
  });
  Future<Either<String?, List<PromoBannerItem>>> getPromoBanner({
    int page,
    int limit,
  });
  Future<Either<String?, PromoBannerDetailEntity>> getPromoBannerDetailEntity({
    required int id,
  });
}

class NewsProvider implements ISlideProvider {
  final ApiClientService client;

  NewsProvider(this.client);

  @override
  Future<Either<String?, List<SlideItem>>> getNews({
    int page = 1,
    int limit = 3,
  }) async {
    final query = {
      'page': page,
      'limit': limit,
    };

    final res = await client.request<SlideEntity>(
      route: SlideRoute(SlideEndpoint.getNews),
      decodeData: (data) => SlideEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message).map((r) => r.records);
  }

  @override
  Future<Either<String?, List<SlideItem>>> getWebinar({
    int page = 1,
    int limit = 3,
  }) async {
    final query = {
      'page': page,
      'limit': limit,
    };

    final res = await client.request<SlideEntity>(
      route: SlideRoute(SlideEndpoint.getWebinar),
      decodeData: (data) => SlideEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message).map((r) => r.records);
  }

  @override
  Future<Either<String?, List<SlideItem>>> getDailyAnalysis({
    int page = 1,
    int limit = 3,
  }) async {
    final query = {
      'page': page,
      'limit': limit,
    };

    final res = await client.request<SlideEntity>(
      route: SlideRoute(SlideEndpoint.getDailyAnalysis),
      decodeData: (data) => SlideEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message).map((r) => r.records);
  }

  @override
  Future<Either<String?, List<PromoBannerItem>>> getPromoBanner({
    int page = 1,
    int limit = 3,
  }) async {
    final query = {
      'page': page,
      'limit': limit,
    };

    final res = await client.request<PromoBannerEntity>(
      route: SlideRoute(SlideEndpoint.getPromoBanner),
      decodeData: (data) => PromoBannerEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message).map((r) => r.records);
  }

  @override
  Future<Either<String?, PromoBannerDetailEntity>> getPromoBannerDetailEntity(
      {required int id}) async {
    final res = await client.request<PromoBannerDetailEntity>(
      route: SlideRoute(SlideEndpoint.getPromoBannerDetail, param: id),
      decodeData: (data) => PromoBannerDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message).map((r) => r);
  }
}
