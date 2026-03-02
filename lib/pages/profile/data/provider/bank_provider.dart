import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum BankEndpoint {
  getBankList,
  getBankSelection,
  addBank,
  deleteBank,
  getBankById,
  updateBank
}

class BankRoute implements ApiRouteConfigurable {
  final BankEndpoint endpoint;
  final String urlParams;

  BankRoute(this.endpoint, {this.urlParams = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case BankEndpoint.getBankList:
        return RequestOptions(
          path: '/user/settings/bank',
          method: ApiMethod.get,
        );

      case BankEndpoint.getBankSelection:
        return RequestOptions(
          path: '/user/wallet/deposit/bank-data',
          method: ApiMethod.get,
        );

      case BankEndpoint.addBank:
        return RequestOptions(
          path: '/user/settings/bank',
          method: ApiMethod.post,
        );
      case BankEndpoint.getBankById:
        return RequestOptions(
          path: '/user/settings/bank/$urlParams',
          method: ApiMethod.get,
        );

      case BankEndpoint.updateBank:
        return RequestOptions(
          path: '/user/settings/bank/$urlParams',
          method: ApiMethod.put,
        );
      case BankEndpoint.deleteBank:
        return RequestOptions(
          path: '/user/settings/bank/$urlParams',
          method: ApiMethod.delete,
        );
    }
  }
}

abstract class IBankProvider {
  Future addBank({
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  });

  Future updateBank({
    required String id,
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  });

  Future<Either<String?, List<BankEntity>>> getBankSelection();

  Future<Either<String?, List<BankDataEntity>>> getBankList();

  Future<Either<String?, BankDataEntity>> getBankById(String id);

  Future deleteBank(String id);
}

class BankProvider implements IBankProvider {
  final ApiClientService client;

  BankProvider(this.client);

  @override
  Future<Either<String?, List<BankDataEntity>>> getBankList() async {
    final res = await client.requestList<BankDataEntity>(
      route: BankRoute(BankEndpoint.getBankList),
      decodeData: (data) => BankDataEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, BankDataEntity>> getBankById(String id) async {
    final res = await client.request<BankDataEntity>(
      route: BankRoute(BankEndpoint.getBankById, urlParams: id),
      decodeData: (data) => BankDataEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<BankEntity>>> getBankSelection() async {
    final res = await client.requestList<BankEntity>(
      route: BankRoute(BankEndpoint.getBankSelection),
      decodeData: (data) => BankEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future addBank({
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  }) async {
    final formData = {
      'bank_id': bankId,
      'account_name': accountName,
      'account_number': accountNumber,
      'bank_city': bankCity
    };

    final res = await client.requestIgnoreData(
      route: BankRoute(BankEndpoint.addBank),
      data: formData,
    );

    return res.leftMap((l) => l?.dataFail);
  }

  @override
  Future updateBank({
    required String id,
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  }) async {
    final formData = {
      'bank_id': bankId,
      'account_name': accountName,
      'account_number': accountNumber,
      'bank_city': bankCity
    };

    final res = await client.requestIgnoreData(
      route: BankRoute(BankEndpoint.updateBank, urlParams: id),
      data: formData,
    );
    return res.leftMap((l) => l?.dataFail);
  }

  @override
  Future deleteBank(String page) async {
    return client.requestIgnoreData(
      route: BankRoute(BankEndpoint.deleteBank, urlParams: page),
    );
  }
}
