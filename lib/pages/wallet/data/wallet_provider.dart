import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/address_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_history_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_journal_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_status_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum WalletEndpoint {
  getBalance,
  getJournal,
  getHistory, // new version
  getHistoryDetail, // new version
  getMethodFilter,
  getStatusFilter,
  getWalletActionStatus,
  getAddressWgict,
}

class WalletRoute implements ApiRouteConfigurable {
  final WalletEndpoint endpoint;
  final String? params;

  WalletRoute(this.endpoint, {this.params});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case WalletEndpoint.getBalance:
        return RequestOptions(
          path: '/user/get-balance',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getJournal:
        return RequestOptions(
          path: '/user/wallet',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getHistory:
        return RequestOptions(
          path: '/user/wallet/history',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getHistoryDetail:
        return RequestOptions(
          path: '/user/wallet/history/$params',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getMethodFilter:
        return RequestOptions(
          path: '/user/wallet/method-selection',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getStatusFilter:
        return RequestOptions(
          path: '/user/wallet/status-selection',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getWalletActionStatus:
        return RequestOptions(
          path: '/user/wallet/status',
          method: ApiMethod.get,
        );

      case WalletEndpoint.getAddressWgict:
        return RequestOptions(
          path: '/user/wallet/crypto-transfer/wgict-address',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IWalletProvider {
  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, WalletJournalEntity>> getJournal({
    num? method,
    String? dateFrom,
    String? dateTo,
    num? status,
    num? page,
  });

  Future<Either<String?, List<WalletHistoryEntity>>> getHistory({
    int? method,
    String? dateFrom,
    String? dateTo,
    int? status,
    int? page,
    int? limit,
  });

  Future<Either<String?, WalletHistoryEntity>> getHistoryDetail({
    required String id,
  });

  Future<Either<String?, List<ItemEntity>>> getMethodFilter();

  Future<Either<String?, List<ItemEntity>>> getStatusFilter();

  Future<Either<String?, WalletStatusEntity>> getWalletActionStatus();

  Future<Either<String?, AddressEntity>> getAddressWgict();
}

class WalletProvider implements IWalletProvider {
  final ApiClientService client;

  WalletProvider(this.client);

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() async {
    final res = await client.request<UserBalanceEntity>(
      route: WalletRoute(WalletEndpoint.getBalance),
      decodeData: (data) => UserBalanceEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, WalletJournalEntity>> getJournal({
    num? method,
    String? dateFrom,
    String? dateTo,
    num? status,
    num? page,
  }) async {
    final query = {
      'method': method,
      'date_from': dateFrom,
      'date_to': dateTo,
      'status': status,
      'page': page,
      'limit': 15,
    };

    final res = await client.request<WalletJournalEntity>(
      route: WalletRoute(WalletEndpoint.getJournal),
      decodeData: (data) => WalletJournalEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<WalletHistoryEntity>>> getHistory({
    int? method,
    String? dateFrom,
    String? dateTo,
    int? status,
    int? page,
    int? limit,
  }) async {
    final query = {
      'method': method,
      'date_from': dateFrom,
      'date_to': dateTo,
      'status': status,
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<WalletHistoryEntity>(
      route: WalletRoute(WalletEndpoint.getHistory),
      decodeData: (data) => WalletHistoryEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, WalletHistoryEntity>> getHistoryDetail({
    required String id,
  }) async {
    final res = await client.request<WalletHistoryEntity>(
      route: WalletRoute(WalletEndpoint.getHistoryDetail, params: id),
      decodeData: (data) => WalletHistoryEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getMethodFilter() async {
    final res = await client.requestList<ItemEntity>(
      route: WalletRoute(WalletEndpoint.getMethodFilter),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getStatusFilter() async {
    final res = await client.requestList<ItemEntity>(
      route: WalletRoute(WalletEndpoint.getStatusFilter),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, WalletStatusEntity>> getWalletActionStatus() async {
    final res = await client.request<WalletStatusEntity>(
      route: WalletRoute(WalletEndpoint.getWalletActionStatus),
      decodeData: (data) => WalletStatusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, AddressEntity>> getAddressWgict() async {
    final res = await client.request<AddressEntity>(
      route: WalletRoute(WalletEndpoint.getAddressWgict),
      decodeData: (data) => AddressEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
