import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/voucher_p2p/domain/entity/voucher_history_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum VoucherP2PEndpoint {
  redeemVoucher,
  getHistory,
}

class VoucherP2PRoute implements ApiRouteConfigurable {
  final VoucherP2PEndpoint endpoint;

  VoucherP2PRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case VoucherP2PEndpoint.redeemVoucher:
        return RequestOptions(
          path: '/user/wallet/voucher-p2p/redeem',
          method: ApiMethod.post,
        );

      case VoucherP2PEndpoint.getHistory:
        return RequestOptions(
          path: '/user/wallet/voucher-p2p/redeem-histories',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IVoucherP2pProvider {
  Future<Either<ErrorResponse?, void>> redeemVoucher({
    required String voucher,
  });

  Future<Either<String?, List<HistoryItem>>> getHistory({
    required int page,
  });
}

class VoucherP2pProvider implements IVoucherP2pProvider {
  final ApiClientService client;

  VoucherP2pProvider(this.client);

  @override
  Future<Either<ErrorResponse?, void>> redeemVoucher({
    required String voucher,
  }) async {
    final data = {
      "voucher_code": voucher,
    };

    final formData = FormData.fromMap(data);

    final res = await client.requestIgnoreData(
      route: VoucherP2PRoute(VoucherP2PEndpoint.redeemVoucher),
      data: formData,
    );

    return res;
  }

  @override
  Future<Either<String?, List<HistoryItem>>> getHistory({
    required int page,
  }) async {
    final query = {
      'page': page,
      'limit': 10,
    };

    final res = await client.requestRecords<HistoryItem>(
      route: VoucherP2PRoute(VoucherP2PEndpoint.getHistory),
      decodeData: (data) => HistoryItem.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }
}
