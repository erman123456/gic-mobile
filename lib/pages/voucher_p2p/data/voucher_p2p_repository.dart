import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/voucher_p2p/data/voucher_p2p_provider.dart';
import 'package:gic_mobile/pages/voucher_p2p/domain/entity/voucher_history_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IVoucherP2pRepository {
  Future<Either<ErrorResponse?, void>> redeemVoucher({
    required String voucher,
  });

  Future<Either<String?, List<HistoryItem>>> getHistory({
    required int page,
  });
}

class VoucherP2pRepository implements IVoucherP2pRepository {
  final IVoucherP2pProvider provider;

  VoucherP2pRepository(
    this.provider,
  );

  @override
  Future<Either<ErrorResponse?, void>> redeemVoucher({
    required String voucher,
  }) async {
    return provider.redeemVoucher(voucher: voucher);
  }

  @override
  Future<Either<String?, List<HistoryItem>>> getHistory({
    required int page,
  }) {
    return provider.getHistory(page: page);
  }
}
