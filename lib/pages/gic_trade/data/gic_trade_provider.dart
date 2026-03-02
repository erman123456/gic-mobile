import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/activity_profile_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/ecn_feature_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/ecn_spread_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/get_accounts_list_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_open_trade_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/minimum_deposit_amount_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_form_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_type_list_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum GicTradeEndpoint {
  getAccounts,
  getRequestType,
  getRequestTypeChild,
  getRequestFormDetail,
  requestTradeAccount, // new format
  getAccountDetails,
  requestLiveAccount,
  requestDemoAccount,
  requestPromoAccount,
  changeMmAttachStatus,
  resetPassword,
  getOpenTradeList,
  getHistoryTradeList,
  getEcnFeature,
  getEcnSpread,
  getMinimumDeposit,
  getActivityProfile,
  deleteAccount
}

const int limit = 5;

class GicTradeRoute implements ApiRouteConfigurable {
  final GicTradeEndpoint endpoint;
  final String urlParams;
  final String urlParams2;

  GicTradeRoute(
    this.endpoint, {
    this.urlParams = '',
    this.urlParams2 = '',
  });

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case GicTradeEndpoint.getAccounts:
        return RequestOptions(
          path: '/user/forex-trading/list-accounts',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getRequestType:
        return RequestOptions(
          path: '/user/forex-trading/request-types',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getRequestTypeChild:
        return RequestOptions(
          path: '/user/forex-trading/request-types/$urlParams',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getRequestFormDetail:
        return RequestOptions(
          path:
              '/user/forex-trading/request-types/$urlParams/detail/$urlParams2',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.requestTradeAccount:
        return RequestOptions(
          path: '/user/forex-trading/accounts/request',
          method: ApiMethod.post,
        );
      case GicTradeEndpoint.getAccountDetails:
        return RequestOptions(
          path: '/user/forex-trading/accounts/$urlParams',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.requestLiveAccount:
        return RequestOptions(
          path: '/user/forex-trading/accounts/live-request',
          method: ApiMethod.post,
        );
      case GicTradeEndpoint.requestDemoAccount:
        return RequestOptions(
          path: '/user/forex-trading/accounts/demo-request',
          method: ApiMethod.post,
        );
      case GicTradeEndpoint.requestPromoAccount:
        return RequestOptions(
          path: '/user/forex-trading/accounts/promo-request',
          method: ApiMethod.post,
        );
      case GicTradeEndpoint.resetPassword:
        return RequestOptions(
          path: '/user/forex-trading/accounts/reset-password',
          method: ApiMethod.post,
        );
      case GicTradeEndpoint.changeMmAttachStatus:
        return RequestOptions(
          path: '/user/forex-trading/accounts/mm-attach',
          method: ApiMethod.post,
        );
      case GicTradeEndpoint.getOpenTradeList:
        return RequestOptions(
          path: '/user/forex-trading/accounts/open-trades/$urlParams',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getHistoryTradeList:
        return RequestOptions(
          path: '/user/forex-trading/accounts/order-histories/$urlParams',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getEcnFeature:
        return RequestOptions(
          path:
              '/user/forex-trading/request-types/$urlParams/detail/$urlParams2/detail',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getEcnSpread:
        return RequestOptions(
          path:
              '/user/forex-trading/request-types/$urlParams/detail/$urlParams2/spread-list',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getMinimumDeposit:
        return RequestOptions(
          path: '/user/forex-trading/request-types-rules/minimum-deposit',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.getActivityProfile:
        return RequestOptions(
          path: '/user/forex-trading/accounts/profile-activity/$urlParams',
          method: ApiMethod.get,
        );
      case GicTradeEndpoint.deleteAccount:
        return RequestOptions(
          path: '/user/forex-trading/accounts/delete-account',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IGicTradeProvider {
  Future<Either<String?, List<GetAccountsListEntity>>> getAccounts();

  Future<Either<String?, List<RequestTypeListEntity>>> getRequestType();

  Future<Either<String?, List<RequestTypeListEntity>>> getRequestTypeChild({
    required String id,
  });

  Future<Either<String?, RequestFormDetailEntity>> getRequestFormDetail({
    required String id,
    required String idChild,
  });

  Future<Either<String?, FundTransferAccountEntity>> requestTradeAccount({
    required int parentAccountTypeId,
    required int accountTypeId,
    required int currencyOptionId,
    required int leverageOptionId,
    required int mt5OptionId,
  });

  Future<Either<ErrorResponse?, AccountDetailEntity>> getAccountDetails({
    required String loginNumber,
    required int typeId,
  });

  Future requestLiveAccount({
    required int accountType,
  });

  Future requestDemoAccount();

  Future requestPromoAccount({
    required String promoCode,
  });

  Future resetPassword({
    required String accountNumber,
    required int typeId,
    required int serverId,
  });

  Future changeMmAttachStatus({
    required String accountNumber,
  });

  Future<Either<String?, GicTradeOpenTradeEntity>> getOpenTradeList({
    required String accountNumber,
    required int typeId,
    int page,
  });

  Future<Either<String?, GicTradeHistoryEntity>> getHistoryTradeList(
      {required String accountNumber,
      required int typeId,
      int page,
      required int dateFilter,
      required String startDate,
      required String endDate});

  Future<Either<String?, EcnFeatureEntity>> getEcnFeature({
    required int idParentType,
    required int idChildType,
  });

  Future<Either<String?, List<EcnSpreadEntity>>> getEcnSpread({
    required int idParentType,
    required int idChildType,
    required int page,
    int? limit,
  });

  Future<Either<String?, MinimumDepositAmountEntity>> getMinimumDeposit({
    required String key,
  });

  Future<Either<String?, ActivityProfileEntity>> getActivityProfile({
    required int type,
    required int dateFilter,
    required String startDate,
    required String endDate,
  });

  Future<Either<String?, void>> deleteAccount({
    required int accountNumber,
    required int serverId,
    required String reason,
  });
}

class GicTradeProvider implements IGicTradeProvider {
  final ApiClientService client;

  GicTradeProvider(this.client);

  @override
  Future<Either<String?, List<GetAccountsListEntity>>> getAccounts() async {
    final res = await client.requestList<GetAccountsListEntity>(
      route: GicTradeRoute(GicTradeEndpoint.getAccounts),
      decodeData: (data) => GetAccountsListEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<RequestTypeListEntity>>> getRequestType() async {
    final res = await client.requestList<RequestTypeListEntity>(
      route: GicTradeRoute(GicTradeEndpoint.getRequestType),
      decodeData: (data) => RequestTypeListEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<RequestTypeListEntity>>> getRequestTypeChild({
    required String id,
  }) async {
    final res = await client.requestList<RequestTypeListEntity>(
      route: GicTradeRoute(GicTradeEndpoint.getRequestTypeChild, urlParams: id),
      decodeData: (json) => RequestTypeListEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestFormDetailEntity>> getRequestFormDetail({
    required String id,
    required String idChild,
  }) async {
    final res = await client.request<RequestFormDetailEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getRequestFormDetail,
        urlParams: id,
        urlParams2: idChild,
      ),
      decodeData: (json) => RequestFormDetailEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, FundTransferAccountEntity>> requestTradeAccount({
    required int parentAccountTypeId,
    required int accountTypeId,
    required int currencyOptionId,
    required int leverageOptionId,
    required int mt5OptionId,
  }) async {
    final data = FormData.fromMap({
      "parrent_account_type_id": parentAccountTypeId,
      "account_type_id": accountTypeId,
      "currency_option_id": currencyOptionId,
      "leverage_option_id": leverageOptionId,
      "mt5_option_id": mt5OptionId,
    });

    final res = await client.request<FundTransferAccountEntity>(
      route: GicTradeRoute(GicTradeEndpoint.requestTradeAccount),
      data: data,
      decodeData: (data) => FundTransferAccountEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, AccountDetailEntity>> getAccountDetails({
    required String loginNumber,
    required int typeId,
  }) async {
    final queryData = {
      'type': typeId,
    };
    return client.request<AccountDetailEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getAccountDetails,
        urlParams: loginNumber,
      ),
      queryParams: queryData,
      decodeData: (data) => AccountDetailEntity.fromJson(data),
    );
  }

  @override
  Future requestLiveAccount({
    required int accountType,
  }) async {
    final data = FormData.fromMap({
      'account_type': accountType,
    });

    final res = await client.requestIgnoreData(
      route: GicTradeRoute(GicTradeEndpoint.requestLiveAccount),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future requestDemoAccount() async {
    final res = await client.requestIgnoreData(
      route: GicTradeRoute(GicTradeEndpoint.requestDemoAccount),
      contentType: Headers.formUrlEncodedContentType,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future requestPromoAccount({
    required String promoCode,
  }) async {
    final data = FormData.fromMap({
      'promo_code': promoCode,
    });

    final res = await client.requestIgnoreData(
      route: GicTradeRoute(GicTradeEndpoint.requestPromoAccount),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future resetPassword({
    required String accountNumber,
    required int typeId,
    required int serverId,
  }) async {
    final data = FormData.fromMap({
      'account_number': accountNumber,
      'type_id': typeId,
      'server_id': serverId,
    });

    final res = await client.requestIgnoreData(
      route: GicTradeRoute(GicTradeEndpoint.resetPassword),
      data: data,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future changeMmAttachStatus({
    required String accountNumber,
  }) async {
    final data = FormData.fromMap({
      'account_number': accountNumber,
    });

    final res = await client.requestIgnoreData(
      route: GicTradeRoute(GicTradeEndpoint.changeMmAttachStatus),
      data: data,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, GicTradeOpenTradeEntity>> getOpenTradeList({
    required String accountNumber,
    required int typeId,
    int? page,
  }) async {
    final formData = ({
      'type': typeId,
      'limit': 10,
      'page': page,
    });
    final res = await client.request<GicTradeOpenTradeEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getOpenTradeList,
        urlParams: accountNumber,
      ),
      decodeData: (data) => GicTradeOpenTradeEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, GicTradeHistoryEntity>> getHistoryTradeList(
      {required String accountNumber,
      required int typeId,
      int? page,
      required int dateFilter,
      required String startDate,
      required String endDate}) async {
    final formData = ({
      'type': typeId,
      'limit': 10,
      'page': page,
      'date_filter': dateFilter,
      'start_date': startDate,
      'end_date': endDate,
    });
    final res = await client.request<GicTradeHistoryEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getHistoryTradeList,
        urlParams: accountNumber,
      ),
      decodeData: (data) => GicTradeHistoryEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, EcnFeatureEntity>> getEcnFeature({
    required int idParentType,
    required int idChildType,
  }) async {
    final res = await client.request<EcnFeatureEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getEcnFeature,
        urlParams: idParentType.toString(),
        urlParams2: idChildType.toString(),
      ),
      decodeData: (data) => EcnFeatureEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<EcnSpreadEntity>>> getEcnSpread({
    required int idParentType,
    required int idChildType,
    required int page,
    int? limit,
  }) async {
    final query = ({
      'page': page,
      'limit': limit,
    });

    final res = await client.requestRecords<EcnSpreadEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getEcnSpread,
        urlParams: idParentType.toString(),
        urlParams2: idChildType.toString(),
      ),
      decodeData: (data) => EcnSpreadEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MinimumDepositAmountEntity>> getMinimumDeposit({
    required String key,
  }) async {
    final query = ({
      'key': key,
    });

    final res = await client.request<MinimumDepositAmountEntity>(
      route: GicTradeRoute(GicTradeEndpoint.getMinimumDeposit),
      decodeData: (data) => MinimumDepositAmountEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ActivityProfileEntity>> getActivityProfile({
    required int type,
    required int dateFilter,
    required String startDate,
    required String endDate,
  }) async {
    final queryParams = {
      'date_filter': dateFilter,
      'start_date': startDate,
      'end_date': endDate,
    };

    final res = await client.request<ActivityProfileEntity>(
      route: GicTradeRoute(
        GicTradeEndpoint.getActivityProfile,
        urlParams: type.toString(),
      ),
      decodeData: (data) => ActivityProfileEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> deleteAccount({
    required int accountNumber,
    required int serverId,
    required String reason,
  }) async {
    final formData = {
      'account_number': accountNumber,
      'server_id': serverId,
      'reason': reason,
    };

    final res = await client.requestIgnoreData(
      route: GicTradeRoute(
        GicTradeEndpoint.deleteAccount,
      ),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }
}
