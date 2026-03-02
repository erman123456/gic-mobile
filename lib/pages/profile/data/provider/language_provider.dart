import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/language_selected_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/language_selection_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum LanguageEndpoint {
  getListLanguage,
  changeLanguage,
  getLanguageSelected,
}

class LanguageRoute implements ApiRouteConfigurable {
  final LanguageEndpoint endpoint;

  LanguageRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case LanguageEndpoint.getListLanguage:
        return RequestOptions(
          path: '/user/settings/language',
          method: ApiMethod.get,
        );
      case LanguageEndpoint.getLanguageSelected:
        return RequestOptions(
          path: '/user/settings/language/selected',
          method: ApiMethod.get,
        );
      case LanguageEndpoint.changeLanguage:
        return RequestOptions(
          path: '/user/settings/language',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class ILanguageProvider {
  Future<Either<String?, List<LanguageSelectionEntity>>> getListLanguage();

  Future<Either<String?, LanguageSelectedEntity>> getLanguageSelected();

  Future changeLanguage({
    required String languageKey,
  });
}

class LanguageProvider implements ILanguageProvider {
  final ApiClientService client;

  LanguageProvider(this.client);

  @override
  Future<Either<String?, List<LanguageSelectionEntity>>> getListLanguage() async {
    final res = await client.requestList<LanguageSelectionEntity>(
      route: LanguageRoute(LanguageEndpoint.getListLanguage),
      decodeData: (data) => LanguageSelectionEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future changeLanguage({required String languageKey}) async {
    final data = FormData.fromMap({
      'language_key': languageKey,
    });

    return client.requestIgnoreData(
      route: LanguageRoute(LanguageEndpoint.changeLanguage),
      data: data,
    );
  }

  @override
  Future<Either<String?, LanguageSelectedEntity>> getLanguageSelected() async {
    final res = await client.request<LanguageSelectedEntity>(
      route: LanguageRoute(LanguageEndpoint.getLanguageSelected),
      decodeData: (data) => LanguageSelectedEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }
}
