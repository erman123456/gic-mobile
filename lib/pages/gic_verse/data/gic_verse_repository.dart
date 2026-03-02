import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/address_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_open_trade_entity.dart';
import 'package:gic_mobile/pages/gic_verse/data/provider/gic_verse_provider.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/batch_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/claim_gas_fee_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/detail_buy_market_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/market_status_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/month_selection_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_claim_all_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_rarity_entity.dart';
import 'package:gic_mobile/pages/gic_verse/data/provider/gic_verse_v1_provider.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_store_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/profit_claim_item_entity.dart';
import 'package:gic_mobile/pages/wallet/data/wallet_provider.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/user_balance_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IGicVerseRepository {
  Future<Either<String?, UserBalanceEntity>> getUserBalance();

  Future<Either<String?, List<ItemEntity>>> getBatches();

  Future<Either<String?, BatchDetailEntity>> getBatchesDetail({
    required String batchId,
  });

  Future<Either<String?, List<NftRarityEntity>>> getRarity();

  Future<Either<String?, List<NftStoreEntity>>> getMarketSessionNft({
    required String batchId,
    required int page,
    int? limit,
  });

  Future<Either<String?, List<NftStoreEntity>>> getMarketAnotherNft({
    required String batchId,
    required String mmId,
  });

  Future<Either<String?, NftStoreEntity>> getMarketDetailNft({
    required String mmId,
    required String batchId,
  });

  Future<Either<String?, MyNftEntity>> buyMarketNft({
    required String mmId,
  });

  Future<Either<String?, MyNftEntity>> generateImageGacha({
    required String mmId,
    required int nftId,
  });

  Future<Either<String?, DetailBuyMarketNftEntity>> getDetailBuyMarketNft({
    required String mmId,
  });

  Future<Either<String?, MyFreeNftEntity>> claimFreeNft();

  Future<Either<String?, MyFreeNftEntity>> getDetailClaimFreeNft();

  Future<Either<String?, ApiRecordsResponse<MyNftEntity>>> getMyNfts({
    required int page,
    int limit = 10,
  });

  Future<Either<String?, MyNftEntity>> getMyNftDetail({
    required String idNft,
  });

  Future<Either<String?, ApiRecordsResponse<MyFreeNftEntity>>> getMyFreeNfts({
    required int page,
    required int limit,
  });

  Future<Either<String?, List<MyFreeNftEntity>>> getMyFreeNftList({
    required int page,
    required int limit,
  });

  Future<Either<String?, MyFreeNftEntity>> getMyFreeNftDetail({
    required String idNft,
  });

  Future<Either<String?, List<ItemEntity>>> getYearSelection();

  Future<Either<String?, List<ProfitClaimItemEntity>>> getMyNftProfitClaims({
    required String idNft,
    required String mmId,
    required int year,
  });

  Future<Either<String?, void>> claimsMyNftProfit({
    required String idNft,
    required int year,
    required int month,
  });

  Future<Either<String?, List<ProfitClaimItemEntity>>> getMyNftSpecialClaims({
    required String idNft,
    required String batchId,
    required int year,
  });

  Future<Either<String?, void>> claimsMyNftSpecial({
    required String idNft,
    required int batchId,
    required int year,
    required int month,
  });

  Future<Either<String?, AccountDetailEntity>> getMmDetail({
    required String accountNumber,
  });

  Future<Either<String?, GicTradeOpenTradeEntity>> getMmOpenPosition({
    required String accountNumber,
    int? page,
    int? limit,
  });

  Future<Either<String?, GicTradeHistoryEntity>> getMmHistory({
    required String accountNumber,
    int? page,
    int? limit,
  });

  Future<Either<String?, InfoGuideEntity>> getClaimInfo();

  Future<Either<String?, InfoGuideEntity>> getBuyNftInfo();

  Future<Either<String?, AddressEntity>> getAddressWgict();

  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeClaimProfit({
    required String idNft,
    required int year,
    required int month,
  });

  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeClaimSpecial({
    required String idNft,
    required String batchId,
    required int year,
    required int month,
  });

  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeTransfer({
    required String idNft,
    required String toAddress,
    required int type,
  });

  Future<Either<String?, PublicFileEntity>> getPublicFile();

  Future<Either<String?, RequestOtpEntity>> sendTransferEmailOtp();

  Future<Either<String?, RequestOtpEntity>> sendTransferSmsOtp({
    required int type,
  });

  Future<Either<ErrorResponse?, void>> transferNft({
    required String idNft,
    required String smsOtpCode,
    required String emailOtpCode,
    required String toAddress,
    required int type,
  });

  Future<Either<String?, List<MonthSelectionEntity>>> getMonthSelection();

  Future<Either<String?, MyNftClaimAllEntity>> getMyNftClaimAll({
    required String month,
    required String year,
  });

  Future<Either<String?, void>> myNftClaimAll({
    required String year,
    required String month,
  });

  Future<Either<String?, MarketStatusEntity>> getMarketStatus();
}

class GicVerseRepository implements IGicVerseRepository {
  final IWalletProvider walletProvider;
  final IGicVerseProvider provider;
  final IGicVerseV1Provider providerV1;
  final IInfoGuideProvider infoGuideProvider;
  final IPublicFileProvider publicFileProvider;

  GicVerseRepository(
    this.walletProvider,
    this.provider,
    this.providerV1,
    this.infoGuideProvider,
    this.publicFileProvider,
  );

  @override
  Future<Either<String?, UserBalanceEntity>> getUserBalance() {
    return walletProvider.getBalance();
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getBatches() {
    return provider.getBatches();
  }

  @override
  Future<Either<String?, BatchDetailEntity>> getBatchesDetail({
    required String batchId,
  }) {
    return provider.getBatchesDetail(batchId: batchId);
  }

  @override
  Future<Either<String?, List<NftRarityEntity>>> getRarity() {
    return provider.getRarity();
  }

  @override
  Future<Either<String?, List<NftStoreEntity>>> getMarketSessionNft({
    required String batchId,
    required int page,
    int? limit,
  }) {
    return provider.getMarketSessionNft(
      batchId: batchId,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, List<NftStoreEntity>>> getMarketAnotherNft({
    required String batchId,
    required String mmId,
  }) {
    return provider.getMarketAnotherNft(
      batchId: batchId,
      mmId: mmId,
    );
  }

  @override
  Future<Either<String?, NftStoreEntity>> getMarketDetailNft({
    required String mmId,
    required String batchId,
  }) {
    return provider.getMarketDetailNft(mmId: mmId, batchId: batchId);
  }

  @override
  Future<Either<String?, MyNftEntity>> buyMarketNft({
    required String mmId,
  }) {
    return provider.buyMarketNft(mmId: mmId);
  }

  @override
  Future<Either<String?, MyNftEntity>> generateImageGacha({
    required String mmId,
    required int nftId,
  }) {
    return provider.generateImageGacha(mmId: mmId, nftId: nftId);
  }

  @override
  Future<Either<String?, DetailBuyMarketNftEntity>> getDetailBuyMarketNft({
    required String mmId,
  }) {
    return provider.getDetailBuyMarketNft(
      mmId: mmId,
    );
  }

  @override
  Future<Either<String?, MyFreeNftEntity>> claimFreeNft() async {
    return provider.claimFreeNft();
  }

  @override
  Future<Either<String?, MyFreeNftEntity>> getDetailClaimFreeNft() async {
    return provider.getDetailClaimFreeNft();
  }

  @override
  Future<Either<String?, ApiRecordsResponse<MyNftEntity>>> getMyNfts({
    required int page,
    int limit = 10,
  }) {
    return provider.getMyNfts(page: page, limit: limit);
  }

  @override
  Future<Either<String?, List<MyFreeNftEntity>>> getMyFreeNftList({
    required int page,
    int limit = 10,
  }) {
    return provider.getMyFreeNftList(page: page, limit: limit);
  }

  @override
  Future<Either<String?, MyNftEntity>> getMyNftDetail({
    required String idNft,
  }) {
    return provider.getMyNftDetail(idNft: idNft);
  }

  @override
  Future<Either<String?, ApiRecordsResponse<MyFreeNftEntity>>> getMyFreeNfts({
    required int page,
    int limit = 10,
  }) {
    return provider.getMyFreeNfts(page: page, limit: limit);
  }

  @override
  Future<Either<String?, MyFreeNftEntity>> getMyFreeNftDetail({
    required String idNft,
  }) {
    return provider.getMyFreeNftDetail(idNft: idNft);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getYearSelection() {
    return provider.getYearSelection();
  }

  @override
  Future<Either<String?, List<ProfitClaimItemEntity>>> getMyNftProfitClaims({
    required String idNft,
    required String mmId,
    required int year,
  }) {
    return provider.getMyNftProfitClaims(
      idNft: idNft,
      year: year,
      mmId: mmId,
    );
  }

  @override
  Future<Either<String?, void>> claimsMyNftProfit({
    required String idNft,
    required int year,
    required int month,
  }) {
    return provider.claimsMyNftProfit(
      idNft: idNft,
      year: year,
      month: month,
    );
  }

  @override
  Future<Either<String?, List<ProfitClaimItemEntity>>> getMyNftSpecialClaims({
    required String idNft,
    required String batchId,
    required int year,
  }) {
    return provider.getMyNftSpecialClaims(
      idNft: idNft,
      batchId: batchId,
      year: year,
    );
  }

  @override
  Future<Either<String?, void>> claimsMyNftSpecial({
    required String idNft,
    required int batchId,
    required int year,
    required int month,
  }) {
    return provider.claimsMyNftSpecial(
      idNft: idNft,
      year: year,
      month: month,
      batchId: batchId,
    );
  }

  @override
  Future<Either<String?, AccountDetailEntity>> getMmDetail({
    required String accountNumber,
  }) {
    return providerV1.getMmDetail(accountNumber: accountNumber);
  }

  @override
  Future<Either<String?, GicTradeOpenTradeEntity>> getMmOpenPosition({
    required String accountNumber,
    int? page,
    int? limit,
  }) {
    return providerV1.getMmOpenPosition(
      accountNumber: accountNumber,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, GicTradeHistoryEntity>> getMmHistory({
    required String accountNumber,
    int? page,
    int? limit,
  }) {
    return providerV1.getMmHistory(
      accountNumber: accountNumber,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getClaimInfo() {
    return infoGuideProvider.getGuideInfo(slugName: 'gicverse-claim-info');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getBuyNftInfo() {
    return infoGuideProvider.getGuideInfo(slugName: 'gicverse-buy-info');
  }

  @override
  Future<Either<String?, AddressEntity>> getAddressWgict() {
    return walletProvider.getAddressWgict();
  }

  @override
  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeClaimProfit({
    required String idNft,
    required int year,
    required int month,
  }) {
    return provider.getGasFeeClaimProfit(
        idNft: idNft, year: year, month: month);
  }

  @override
  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeClaimSpecial({
    required String idNft,
    required String batchId,
    required int year,
    required int month,
  }) {
    return provider.getGasFeeClaimSpecial(
      idNft: idNft,
      batchId: batchId,
      year: year,
      month: month,
    );
  }

  @override
  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeTransfer({
    required String idNft,
    required String toAddress,
    required int type,
  }) {
    return provider.getGasFeeTransfer(
      idNft: idNft,
      toAddress: toAddress,
      type: type,
    );
  }

  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() {
    return publicFileProvider.getPublicFile();
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendTransferEmailOtp() {
    return provider.sendTransferEmailOtp();
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendTransferSmsOtp({
    required int type,
  }) {
    return provider.sendTransferSmsOtp(type: type);
  }

  @override
  Future<Either<ErrorResponse?, void>> transferNft({
    required String idNft,
    required String smsOtpCode,
    required String emailOtpCode,
    required String toAddress,
    required int type,
  }) {
    return provider.transferNft(
      idNft: idNft,
      smsOtpCode: smsOtpCode,
      emailOtpCode: emailOtpCode,
      toAddress: toAddress,
      type: type,
    );
  }

  @override
  Future<Either<String?, List<MonthSelectionEntity>>> getMonthSelection() {
    return provider.getMonthSelection();
  }

  @override
  Future<Either<String?, MyNftClaimAllEntity>> getMyNftClaimAll({
    required String month,
    required String year,
  }) {
    return provider.getMyNftClaimAll(month: month, year: year);
  }

  @override
  Future<Either<String?, void>> myNftClaimAll({
    required String month,
    required String year,
  }) {
    return provider.myNftClaimAll(year: year, month: month);
  }

  @override
  Future<Either<String?, MarketStatusEntity>> getMarketStatus() {
    return provider.getMarketStatus();
  }
}
