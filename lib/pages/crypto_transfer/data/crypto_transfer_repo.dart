import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/bridge/data/bridge_provider.dart';
import 'package:gic_mobile/pages/bridge/domain/entity/bridge_currency_info_entity.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/address_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_address_entity.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

import 'crypto_transfer_provider.dart';

abstract class ICryptoTransferRepository {
  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, List<BridgeCurrencyInfoEntity>>> getBalanceWgict();

  Future<Either<String?, AddressEntity>> getAddressWgict();

  Future<Either<String?, RequestOtpEntity>> sendWdOtpEmail({
    required double amount,
    required String address,
    required String iso,
  });

  Future<Either<String?, RequestOtpEntity>> sendWdOtpPhone({
    required double amount,
    required String address,
    required String iso,
    required int type,
  });

  Future<Either<ErrorResponse?, void>> sendWd({
    required String iso,
    required String smsOtp,
    required String emailOtp,
    required String address,
    required double amount,
    required bool isSave,
    required String label,
    required int network,
  });

  Future<Either<String?, CryptoAddressEntity>> getAddress({
    required int id,
  });

  Future<Either<String?, AddressEntity>> generateAddress({
    required int id,
  });
}

class CryptoTransferRepository implements ICryptoTransferRepository {
  final ICryptoTransferProvider cryptoTransferProvider;
  final IWalletProvider walletProvider;
  final IBridgeProvider bridgeProvider;

  CryptoTransferRepository(
    this.cryptoTransferProvider,
    this.walletProvider,
    this.bridgeProvider,
  );

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() async {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, List<BridgeCurrencyInfoEntity>>> getBalanceWgict() {
    return bridgeProvider.getCurrencyInfo();
  }

  @override
  Future<Either<String?, AddressEntity>> getAddressWgict() {
    return walletProvider.getAddressWgict();
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendWdOtpEmail({
    required double amount,
    required String address,
    required String iso,
  }) {
    return cryptoTransferProvider.sendWdOtpEmail(
      amount: amount,
      address: address,
      iso: iso,
    );
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendWdOtpPhone({
    required double amount,
    required String address,
    required String iso,
    required int type,
  }) {
    return cryptoTransferProvider.sendWdOtpPhone(
      amount: amount,
      address: address,
      iso: iso,
      type: type,
    );
  }

  @override
  Future<Either<ErrorResponse?, void>> sendWd({
    required String iso,
    required String smsOtp,
    required String emailOtp,
    required String address,
    required double amount,
    required bool isSave,
    required String label,
    required int network,
  }) {
    return cryptoTransferProvider.wd(
      iso: iso,
      smsOtp: smsOtp,
      emailOtp: emailOtp,
      address: address,
      amount: amount,
      isSave: isSave,
      label: label,
      network: network,
    );
  }

  @override
  Future<Either<String?, CryptoAddressEntity>> getAddress({
    required int id,
  }) {
    return cryptoTransferProvider.getAddress(id: id);
  }

  @override
  Future<Either<String?, AddressEntity>> generateAddress({
    required int id,
  }) {
    return cryptoTransferProvider.generateAddress(id: id);
  }
}
