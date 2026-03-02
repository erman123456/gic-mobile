import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/bank_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/pages/withdraw/data/withdraw_provider.dart';
import 'package:gic_mobile/pages/withdraw/domain/entity/withdraw_request_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IWithdrawRepository {
  Future<Either<ErrorResponse?, void>> withdrawRequest(
      WithdrawRequestEntity data);

  Future<Either<String?, List<BankDataEntity>>> getBankList();

  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, InfoGuideEntity>> getInfoWithdraw();

  Future<Either<String?, RequestOtpEntity>> wdOtpEmail({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
  });

  Future<Either<String?, RequestOtpEntity>> wdOtpPhone({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required int type,
  });

  Future<Either<ErrorResponse?, void>> wd({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required String smsOtp,
    required String emailOtp,
  });
}

class WithdrawRepository implements IWithdrawRepository {
  final IWithdrawProvider withdrawProvider;
  final IBankProvider bankProvider;
  final IWalletProvider walletProvider;
  final IInfoGuideProvider infoGuideProvider;

  WithdrawRepository(
    this.withdrawProvider,
    this.bankProvider,
    this.walletProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<ErrorResponse?, void>> withdrawRequest(
      WithdrawRequestEntity data) async {
    return withdrawProvider.sendRequest(data);
  }

  @override
  Future<Either<String?, List<BankDataEntity>>> getBankList() {
    return bankProvider.getBankList();
  }

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoWithdraw() {
    return infoGuideProvider.getGuideInfo(slugName: 'withdraw');
  }

  @override
  Future<Either<String?, RequestOtpEntity>> wdOtpEmail({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
  }) {
    return withdrawProvider.sendWdOtpEmail(
      bankName: bankName,
      bankBranch: bankBranch,
      bankAccountName: bankAccountName,
      bankAccountNumber: bankAccountNumber,
      amount: amount,
    );
  }

  @override
  Future<Either<String?, RequestOtpEntity>> wdOtpPhone({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required int type,
  }) {
    return withdrawProvider.sendWdOtpPhone(
      bankName: bankName,
      bankBranch: bankBranch,
      bankAccountName: bankAccountName,
      bankAccountNumber: bankAccountNumber,
      amount: amount,
      type: type,
    );
  }

  @override
  Future<Either<ErrorResponse?, void>> wd({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required String smsOtp,
    required String emailOtp,
  }) {
    return withdrawProvider.sendWd(
      bankName: bankName,
      bankBranch: bankBranch,
      bankAccountName: bankAccountName,
      bankAccountNumber: bankAccountNumber,
      amount: amount,
      smsOtp: smsOtp,
      emailOtp: emailOtp,
    );
  }
}
