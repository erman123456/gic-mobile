import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/currency_selected_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/currency_selection_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum CurrencyEndpoint {
  getListCurrency,
  changeCurrency,
  getCurrencySelected,
}

class CurrencyRoute implements ApiRouteConfigurable {
  final CurrencyEndpoint endpoint;

  CurrencyRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case CurrencyEndpoint.getListCurrency:
        return RequestOptions(
          path: '/user/settings/currency',
          method: ApiMethod.get,
        );
      case CurrencyEndpoint.getCurrencySelected:
        return RequestOptions(
          path: '/user/settings/currency/selected',
          method: ApiMethod.get,
        );
      case CurrencyEndpoint.changeCurrency:
        return RequestOptions(
          path: '/user/settings/currency',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class ICurrencyProvider {
  Future<Either<String?, List<CurrencySelectionEntity>>> getListCurrency();

  Future<Either<String?, CurrencySelectedEntity>> getCurrencySelected();

  Future changeCurrency({
    required int currencyId,
  });
}

class CurrencyProvider implements ICurrencyProvider {
  final ApiClientService client;

  CurrencyProvider(this.client);

  @override
  Future<Either<String?, List<CurrencySelectionEntity>>>
      getListCurrency() async {
    final res = await client.requestList<CurrencySelectionEntity>(
      route: CurrencyRoute(CurrencyEndpoint.getListCurrency),
      decodeData: (data) => CurrencySelectionEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future changeCurrency({required int currencyId}) async {
    final data = FormData.fromMap({
      'currency_id': currencyId,
    });

    return client.requestIgnoreData(
      route: CurrencyRoute(CurrencyEndpoint.changeCurrency),
      data: data,
    );
  }

  @override
  Future<Either<String?, CurrencySelectedEntity>> getCurrencySelected() async {
    final res = await client.request<CurrencySelectedEntity>(
      route: CurrencyRoute(CurrencyEndpoint.getCurrencySelected),
      decodeData: (data) => CurrencySelectedEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }
}
