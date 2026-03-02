import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/deposit/data/deposit_provider.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_converter_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_recommendation_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/auto_bca_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/duitku_request_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/list_options_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/manual_deposit_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/payment_method_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/send_deposit_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_provider.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IDepositRepository {
  Future<Either<String?, AutoBcaEntity>> getAutoDepositBca();

  Future<Either<String?, void>> senManualDeposit(ManualDepositEntity data);

  Future<Either<String?, ListOptionsEntity>> getListOptions();

  Future<Either<String?, List<PaymentMethodEntity>>> getPaymentMethod();

  Future<Either<ErrorResponse?, DuitkuRequestEntity>> sendDuitku({
    required String method,
    required num amount,
    String? phoneNumber,
  });

  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, InfoGuideEntity>> getInfoDeposit();

  Future<Either<String?, InfoGuideEntity>> getInfoBank();

  Future<Either<String?, InfoGuideEntity>> getInfoDuitku();

  Future<Either<String?, AmountRecommendationEntity>> getAmountRecommendation();

  Future<Either<String?, InfoGuideEntity>> getInfoOvo();

  Future<Either<String?, AmountConverterEntity>> getAmountConverter({
    required num amount,
    required String iso,
  });

  Future<Either<ErrorResponse?, DuitkuRequestEntity>> sendDeposit(
      SendDepositEntity data);

  Future<Either<String?, List<FundTransferAccountEntity>>>
      getFundTransferAccounts();

  Future<Either<String?, List<BankDataEntity>>> getBankData();
}

class DepositRepository implements IDepositRepository {
  final IDepositProvider depositProvider;
  final IInfoGuideProvider infoGuideProvider;
  final IWalletProvider walletProvider;
  final IFundTransferProvider fundTransfer;

  DepositRepository(
    this.depositProvider,
    this.infoGuideProvider,
    this.walletProvider,
    this.fundTransfer,
  );

  @override
  Future<Either<String?, AutoBcaEntity>> getAutoDepositBca() async {
    return depositProvider.getAutoDepositBca();
  }

  @override
  Future<Either<String?, void>> senManualDeposit(ManualDepositEntity data) async {
    return depositProvider.sendManualDeposit(data);
  }

  @override
  Future<Either<String?, ListOptionsEntity>> getListOptions() async {
    return depositProvider.getListOptions();
  }

  @override
  Future<Either<String?, List<PaymentMethodEntity>>> getPaymentMethod() async {
    return depositProvider.getPaymentMethod();
  }

  @override
  Future<Either<ErrorResponse?, DuitkuRequestEntity>> sendDuitku({
    required String method,
    required num amount,
    String? phoneNumber,
  }) async {
    return depositProvider.duitku(
      method: method,
      amount: amount,
      phoneNumber: phoneNumber,
    );
  }

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() async {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoDeposit() {
    return infoGuideProvider.getGuideInfo(slugName: 'deposit');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoBank() {
    return infoGuideProvider.getGuideInfo(slugName: 'bank');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoDuitku() {
    return infoGuideProvider.getGuideInfo(slugName: 'duitku-info');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoOvo() {
    return infoGuideProvider.getGuideInfo(slugName: 'duitku-info');
  }

  @override
  Future<Either<String?, AmountRecommendationEntity>>
      getAmountRecommendation() {
    return depositProvider.getAmountRecommendation();
  }

  @override
  Future<Either<String?, AmountConverterEntity>> getAmountConverter({
    required num amount,
    required String iso,
  }) {
    return depositProvider.getAmountConverter(amount: amount, iso: iso);
  }

  @override
  Future<Either<String?, List<FundTransferAccountEntity>>>
      getFundTransferAccounts() {
    return fundTransfer.getAccounts();
  }

  @override
  Future<Either<ErrorResponse?, DuitkuRequestEntity>> sendDeposit(
      SendDepositEntity data) {
    return depositProvider.sendDeposit(data);
  }

  @override
  Future<Either<String?, List<BankDataEntity>>> getBankData() {
    return depositProvider.getBankData();
  }
}
