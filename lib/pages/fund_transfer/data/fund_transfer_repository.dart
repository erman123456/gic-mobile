import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_provider.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IFundTransferRepository {
  Future<Either<String?, List<FundTransferAccountEntity>>> getAccounts();

  Future<Either<ErrorResponse?, void>> sendFundTransfer({
    required String fromType,
    required String fromValue,
    required String toType,
    required String toValue,
    required num amount,
  });
}

class FundTransferRepository implements IFundTransferRepository {
  final IFundTransferProvider provider;

  FundTransferRepository(
    this.provider,
  );

  @override
  Future<Either<String?, List<FundTransferAccountEntity>>> getAccounts() {
    return provider.getAccounts();
  }

  @override
  Future<Either<ErrorResponse?, void>> sendFundTransfer({
    required String fromType,
    required String fromValue,
    required String toType,
    required String toValue,
    required num amount,
  }) {
    return provider.sendFundTransfer(
      fromType: fromType,
      fromValue: fromValue,
      toType: toType,
      toValue: toValue,
      amount: amount,
    );
  }
}
