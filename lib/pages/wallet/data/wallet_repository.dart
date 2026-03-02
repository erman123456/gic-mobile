import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_history_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_journal_entity.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_status_entity.dart';

import 'wallet_provider.dart';

abstract class IWalletRepository {
  Future<Either<String?, UserBalanceEntity>> getBalance();

  Future<Either<String?, WalletJournalEntity>> getJournal({
    num method,
    String dateFrom,
    String dateTo,
    num status,
    num page,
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
}

class WalletRepository implements IWalletRepository {
  final IWalletProvider walletProvider;

  WalletRepository(
    this.walletProvider,
  );

  @override
  Future<Either<String?, UserBalanceEntity>> getBalance() async {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, WalletJournalEntity>> getJournal({
    num? method,
    String? dateFrom,
    String? dateTo,
    num? status,
    num? page,
  }) async {
    return walletProvider.getJournal(
      method: method,
      dateFrom: dateFrom,
      dateTo: dateTo,
      status: status,
      page: page,
    );
  }

  @override
  Future<Either<String?, List<WalletHistoryEntity>>> getHistory({
    int? method,
    String? dateFrom,
    String? dateTo,
    int? status,
    int? page,
    int? limit,
  }) {
    return walletProvider.getHistory(
      method: method,
      dateFrom: dateFrom,
      dateTo: dateTo,
      status: status,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, WalletHistoryEntity>> getHistoryDetail({
    required String id,
  }) {
    return walletProvider.getHistoryDetail(id: id);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getMethodFilter() async {
    return walletProvider.getMethodFilter();
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getStatusFilter() async {
    return walletProvider.getStatusFilter();
  }

  @override
  Future<Either<String?, WalletStatusEntity>> getWalletActionStatus() async {
    return walletProvider.getWalletActionStatus();
  }
}
