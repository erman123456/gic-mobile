import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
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
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_provider.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/request_type_list_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IGicTradeRepository {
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

  Future requestLiveAccount({required int accountType});

  Future requestDemoAccount();

  Future requestPromoAccount({required String promoCode});

  Future<Either<String?, PublicFileEntity>> getPublicFile();

  Future resetPassword({
    required String accountNumber,
    required int typeId,
    required int serverId,
  });

  Future changeMmAttachStatus({required String accountNumber});

  Future<Either<String?, GicTradeOpenTradeEntity>> getOpenTradeList({
    required String accountNumber,
    required int typeId,
    int page = 1,
  });

  Future<Either<String?, GicTradeHistoryEntity>> getHistoryTradeList(
      {required String accountNumber,
      required int typeId,
      int page = 1,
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

  Future<Either<String?, InfoGuideEntity>> getEcnDepositInfo();

  Future<Either<String?, MinimumDepositAmountEntity>> getMinimumDepositEcn();

  Future<Either<String?, void>> deleteAccount({
    required int accountNumber,
    required int serverId,
    required String reason,
  });

  Future<Either<String?, ActivityProfileEntity>> getActivityProfile({
    required int type,
    required int dateFilter,
    required String startDate,
    required String endDate,
  });
}

class GicTradeRepository implements IGicTradeRepository {
  final IGicTradeProvider provider;
  final IPublicFileProvider publicFileProvider;
  final IInfoGuideProvider infoGuideProvider;

  GicTradeRepository(
    this.provider,
    this.publicFileProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, List<GetAccountsListEntity>>> getAccounts() {
    return provider.getAccounts();
  }

  @override
  Future<Either<String?, List<RequestTypeListEntity>>> getRequestType() {
    return provider.getRequestType();
  }

  @override
  Future<Either<String?, List<RequestTypeListEntity>>> getRequestTypeChild({
    required String id,
  }) {
    return provider.getRequestTypeChild(id: id);
  }

  @override
  Future<Either<String?, RequestFormDetailEntity>> getRequestFormDetail({
    required String id,
    required String idChild,
  }) {
    return provider.getRequestFormDetail(id: id, idChild: idChild);
  }

  @override
  Future<Either<String?, FundTransferAccountEntity>> requestTradeAccount({
    required int parentAccountTypeId,
    required int accountTypeId,
    required int currencyOptionId,
    required int leverageOptionId,
    required int mt5OptionId,
  }) {
    return provider.requestTradeAccount(
      parentAccountTypeId: parentAccountTypeId,
      accountTypeId: accountTypeId,
      currencyOptionId: currencyOptionId,
      leverageOptionId: leverageOptionId,
      mt5OptionId: mt5OptionId,
    );
  }

  @override
  Future<Either<ErrorResponse?, AccountDetailEntity>> getAccountDetails({
    required String loginNumber,
    required int typeId,
  }) async {
    return provider.getAccountDetails(
      loginNumber: loginNumber,
      typeId: typeId,
    );
  }

  @override
  Future requestLiveAccount({required int accountType}) {
    return provider.requestLiveAccount(accountType: accountType);
  }

  @override
  Future requestDemoAccount() {
    return provider.requestDemoAccount();
  }

  @override
  Future requestPromoAccount({required String promoCode}) {
    return provider.requestPromoAccount(promoCode: promoCode);
  }

  @override
  Future resetPassword({
    required String accountNumber,
    required int typeId,
    required int serverId,
  }) {
    return provider.resetPassword(
      accountNumber: accountNumber,
      typeId: typeId,
      serverId: serverId,
    );
  }

  @override
  Future changeMmAttachStatus({required String accountNumber}) {
    return provider.changeMmAttachStatus(accountNumber: accountNumber);
  }

  @override
  Future<Either<String?, GicTradeOpenTradeEntity>> getOpenTradeList({
    required String accountNumber,
    required int typeId,
    int page = 1,
  }) {
    return provider.getOpenTradeList(
      accountNumber: accountNumber,
      typeId: typeId,
      page: page,
    );
  }

  @override
  Future<Either<String?, GicTradeHistoryEntity>> getHistoryTradeList(
      {required String accountNumber,
      required int typeId,
      int page = 1,
      required int dateFilter,
      required String startDate,
      required String endDate}) {
    return provider.getHistoryTradeList(
      accountNumber: accountNumber,
      typeId: typeId,
      page: page,
      dateFilter: dateFilter,
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() async {
    return publicFileProvider.getPublicFile();
  }

  @override
  Future<Either<String?, EcnFeatureEntity>> getEcnFeature({
    required int idParentType,
    required int idChildType,
  }) {
    return provider.getEcnFeature(
      idParentType: idParentType,
      idChildType: idChildType,
    );
  }

  @override
  Future<Either<String?, List<EcnSpreadEntity>>> getEcnSpread({
    required int idParentType,
    required int idChildType,
    required int page,
    int? limit,
  }) {
    return provider.getEcnSpread(
      idParentType: idParentType,
      idChildType: idChildType,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getEcnDepositInfo() {
    return infoGuideProvider.getGuideInfo(slugName: 'ecn-deposit');
  }

  @override
  Future<Either<String?, MinimumDepositAmountEntity>> getMinimumDepositEcn() {
    return provider.getMinimumDeposit(key: 'forex_trading.account.ecn_account');
  }

  @override
  Future<Either<String?, ActivityProfileEntity>> getActivityProfile({
    required int type,
    required int dateFilter,
    required String startDate,
    required String endDate,
  }) async {
    return provider.getActivityProfile(
      type: type,
      dateFilter: dateFilter,
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<Either<String?, void>> deleteAccount({
    required int accountNumber,
    required int serverId,
    required String reason,
  }) {
    return provider.deleteAccount(
        accountNumber: accountNumber, serverId: serverId, reason: reason);
  }
}
