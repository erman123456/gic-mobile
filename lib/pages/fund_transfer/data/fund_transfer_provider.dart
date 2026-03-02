import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';

enum FundTransferEndpoint {
  getAccounts,
  sendFundTransfer,
}

class FundTransferRoute implements ApiRouteConfigurable {
  final FundTransferEndpoint endpoint;
  final String urlParams;

  FundTransferRoute(this.endpoint, {this.urlParams = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case FundTransferEndpoint.getAccounts:
        return RequestOptions(
          path: '/user/wallet/fund-transfer/accounts',
          method: ApiMethod.get,
        );
      case FundTransferEndpoint.sendFundTransfer:
        return RequestOptions(
          path: '/user/wallet/fund-transfer',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IFundTransferProvider {
  Future<Either<String?, List<FundTransferAccountEntity>>> getAccounts();

  Future<Either<ErrorResponse?, void>> sendFundTransfer({
    required String fromType,
    required String fromValue,
    required String toType,
    required String toValue,
    required num amount,
  });
}

class FundTransferProvider implements IFundTransferProvider {
  final ApiClientService client;

  FundTransferProvider(this.client);

  @override
  Future<Either<String?, List<FundTransferAccountEntity>>> getAccounts() async {
    final res = await client.requestList<FundTransferAccountEntity>(
      route: FundTransferRoute(FundTransferEndpoint.getAccounts),
      decodeData: (data) => FundTransferAccountEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> sendFundTransfer({
    required String fromType,
    required String fromValue,
    required String toType,
    required String toValue,
    required num amount,
  }) async {
    final data = {
      'from_type': fromType,
      'from_value': fromValue,
      'to_type': toType,
      'to_value': toValue,
      'amount': amount,
    };

    final formData = FormData.fromMap(data);
    final res = await client.requestIgnoreData(
      route: FundTransferRoute(FundTransferEndpoint.sendFundTransfer),
      data: formData,
    );

    return res;
  }
}
