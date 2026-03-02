import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/batch_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/claim_gas_fee_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/detail_buy_market_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/market_status_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/month_selection_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_free_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_claim_all_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_rarity_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_store_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/profit_claim_item_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum GicVerseEndpoint {
  getMarketBatch,
  getMarketBatchDetail,
  getMarketRarity,
  getMarketSessionNft,
  getMarketDetailNft,
  getMarketAnotherNft,
  buyMarketNft,
  generateImageGacha,
  getDetailBuyMarketNft,
  claimFreeNft,
  getDetailClaimFreeNft,
  getMyNfts,
  getMyNftDetail,
  getMyFreeNfts,
  getMyFreeNftDetail,
  getYearSelection,
  getMyNftProfitClaims,
  claimsMyNftProfit,
  getMyNftSpecialClaims,
  claimsMyNftSpecial,
  getGasFeeClaimProfit,
  getGasFeeClaimSpecial,
  getGasFeeTransfer,
  sendTransferEmailOtp,
  sendTransferSmsOtp,
  transferNft,
  getMonthSelection,
  getMyNftClaimAll,
  myNftClaimAll,
  getMarketStatus
}

class GicVerseRoute implements ApiRouteConfigurable {
  final GicVerseEndpoint endpoint;
  final String params;

  GicVerseRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case GicVerseEndpoint.getMarketBatch:
        return RequestOptions(
          path: "/gic-verse/market/batches",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMarketBatchDetail:
        return RequestOptions(
          path: "/gic-verse/market/batches/$params",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMarketRarity:
        return RequestOptions(
          path: "/gic-verse/market/rarities",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMarketSessionNft:
        return RequestOptions(
          path: "/gic-verse/market/nfts",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMarketAnotherNft:
        return RequestOptions(
          path: "/gic-verse/market/nfts/$params/another-nfts",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMarketDetailNft:
        return RequestOptions(
          path: "/gic-verse/market/nfts/$params",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.buyMarketNft:
        return RequestOptions(
          path: "/gic-verse/market/nfts/$params/buy",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.generateImageGacha:
        return RequestOptions(
          path: "/gic-verse/market/nfts/$params/generate-image-gacha",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.getDetailBuyMarketNft:
        return RequestOptions(
          path: "/gic-verse/market/nfts/$params/buy",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.claimFreeNft:
        return RequestOptions(
          path: "/gic-verse/event/claim-free-nft",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.getDetailClaimFreeNft:
        return RequestOptions(
          path: "/gic-verse/event/claim-free-nft",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMyNfts:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMyNftDetail:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMyFreeNfts:
        return RequestOptions(
          path: "/gic-verse/user/my-free-nfts",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMyFreeNftDetail:
        return RequestOptions(
          path: "/gic-verse/user/my-free-nfts/$params",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getYearSelection:
        return RequestOptions(
          path: "/gic-verse/user/claim-years",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMyNftProfitClaims:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/claims",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.claimsMyNftProfit:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/claims",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.getMyNftSpecialClaims:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/special-claims",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.claimsMyNftSpecial:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/special-claims",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.getGasFeeClaimProfit:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/gas-fee/claims",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getGasFeeClaimSpecial:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/gas-fee/special-claims",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getGasFeeTransfer:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/gas-fee/transfer",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.sendTransferEmailOtp:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/email-otp",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.sendTransferSmsOtp:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/sms-otp",
          method: ApiMethod.post,
        );

      case GicVerseEndpoint.transferNft:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/$params/transfer",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.getMonthSelection:
        return RequestOptions(
          path: "/gic-verse/user/claim-month-year",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.getMyNftClaimAll:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/claim-all",
          method: ApiMethod.get,
        );
      case GicVerseEndpoint.myNftClaimAll:
        return RequestOptions(
          path: "/gic-verse/user/my-nfts/claim-all",
          method: ApiMethod.post,
        );
      case GicVerseEndpoint.getMarketStatus:
        return RequestOptions(
          path: "/gic-verse/market/status",
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IGicVerseProvider {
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
    required int limit,
  });

  Future<Either<String?, MyNftEntity>> getMyNftDetail({
    required String idNft,
  });

  Future<Either<String?, ApiRecordsResponse<MyFreeNftEntity>>> getMyFreeNfts({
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

  Future<Either<String?, List<MyFreeNftEntity>>> getMyFreeNftList({
    required int page,
    required int limit,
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

class GicVerseProvider implements IGicVerseProvider {
  final ApiClientService client;

  GicVerseProvider(this.client);

  @override
  Future<Either<String?, List<ItemEntity>>> getBatches() async {
    final res = await client.requestList<ItemEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMarketBatch),
      decodeData: (json) => ItemEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, BatchDetailEntity>> getBatchesDetail({
    required String batchId,
  }) async {
    final res = await client.request<BatchDetailEntity>(
      route:
          GicVerseRoute(GicVerseEndpoint.getMarketBatchDetail, params: batchId),
      decodeData: (json) => BatchDetailEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<NftRarityEntity>>> getRarity() async {
    final res = await client.requestList<NftRarityEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMarketRarity),
      decodeData: (json) => NftRarityEntity.fromJson(json),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<NftStoreEntity>>> getMarketSessionNft({
    required String batchId,
    required int page,
    int? limit = 10,
  }) async {
    final params = {
      'batch_id': batchId,
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<NftStoreEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMarketSessionNft),
      decodeData: (data) => NftStoreEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<NftStoreEntity>>> getMarketAnotherNft({
    required String batchId,
    required String mmId,
  }) async {
    final params = {
      'batch_id': batchId,
    };

    final res = await client.requestList<NftStoreEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMarketAnotherNft, params: mmId),
      decodeData: (data) => NftStoreEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, NftStoreEntity>> getMarketDetailNft({
    required String mmId,
    required String batchId,
  }) async {
    final params = {
      'batch_id': batchId,
    };

    final res = await client.request<NftStoreEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getMarketDetailNft,
        params: mmId,
      ),
      decodeData: (data) => NftStoreEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyNftEntity>> buyMarketNft({
    required String mmId,
  }) async {
    final res = await client.request<MyNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.buyMarketNft, params: mmId),
      decodeData: (data) => MyNftEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyNftEntity>> generateImageGacha({
    required String mmId,
    required int nftId,
  }) async {
    final data = {
      'nft_id': nftId,
    };

    final res = await client.request<MyNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.generateImageGacha, params: mmId),
      decodeData: (data) => MyNftEntity.fromJson(data),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, DetailBuyMarketNftEntity>> getDetailBuyMarketNft({
    required String mmId,
  }) async {
    final res = await client.request<DetailBuyMarketNftEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getDetailBuyMarketNft,
        params: mmId,
      ),
      decodeData: (data) => DetailBuyMarketNftEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyFreeNftEntity>> claimFreeNft() async {
    final res = await client.request<MyFreeNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.claimFreeNft),
      decodeData: (data) => MyFreeNftEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyFreeNftEntity>> getDetailClaimFreeNft() async {
    final res = await client.request<MyFreeNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getDetailClaimFreeNft),
      decodeData: (data) => MyFreeNftEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ApiRecordsResponse<MyNftEntity>>> getMyNfts({
    required int page,
    required int limit,
  }) async {
    final params = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecordsWithMeta<MyNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMyNfts),
      decodeData: (data) => MyNftEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyNftEntity>> getMyNftDetail({
    required String idNft,
  }) async {
    final res = await client.request<MyNftEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getMyNftDetail,
        params: idNft,
      ),
      decodeData: (data) => MyNftEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ApiRecordsResponse<MyFreeNftEntity>>> getMyFreeNfts({
    required int page,
    required int limit,
  }) async {
    final params = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecordsWithMeta<MyFreeNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMyFreeNfts),
      decodeData: (data) => MyFreeNftEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyFreeNftEntity>> getMyFreeNftDetail({
    required String idNft,
  }) async {
    final res = await client.request<MyFreeNftEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getMyFreeNftDetail,
        params: idNft,
      ),
      decodeData: (data) => MyFreeNftEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getYearSelection() async {
    final res = await client.requestList<ItemEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getYearSelection),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ProfitClaimItemEntity>>> getMyNftProfitClaims({
    required String idNft,
    required String mmId,
    required int year,
  }) async {
    final params = {
      'year': year,
      'mm_id': mmId,
    };

    final res = await client.requestList<ProfitClaimItemEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getMyNftProfitClaims,
        params: idNft,
      ),
      decodeData: (data) => ProfitClaimItemEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> claimsMyNftProfit({
    required String idNft,
    required int year,
    required int month,
  }) async {
    final data = {
      'year': year,
      'month': month,
    };

    final res = await client.requestIgnoreData(
      route: GicVerseRoute(
        GicVerseEndpoint.claimsMyNftProfit,
        params: idNft,
      ),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ProfitClaimItemEntity>>> getMyNftSpecialClaims({
    required String idNft,
    required String batchId,
    required int year,
  }) async {
    final params = {
      'year': year,
      'batch_id': batchId,
    };

    final res = await client.requestList<ProfitClaimItemEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getMyNftSpecialClaims,
        params: idNft,
      ),
      decodeData: (data) => ProfitClaimItemEntity.fromJson(data),
      queryParams: params,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> claimsMyNftSpecial({
    required String idNft,
    required int batchId,
    required int year,
    required int month,
  }) async {
    final data = {
      'year': year,
      'month': month,
      'batch_id': batchId,
    };

    final res = await client.requestIgnoreData(
      route: GicVerseRoute(
        GicVerseEndpoint.claimsMyNftSpecial,
        params: idNft,
      ),
      data: data,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeClaimProfit({
    required String idNft,
    required int year,
    required int month,
  }) async {
    final query = {
      'year': year,
      'month': month,
    };

    final res = await client.request<ClaimGasFeeEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getGasFeeClaimProfit,
        params: idNft,
      ),
      decodeData: (json) => ClaimGasFeeEntity.fromJson(json),
      queryParams: query,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeClaimSpecial({
    required String idNft,
    required String batchId,
    required int year,
    required int month,
  }) async {
    final query = {
      'year': year,
      'month': month,
      'batch_id': batchId,
    };

    final res = await client.request<ClaimGasFeeEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getGasFeeClaimSpecial,
        params: idNft,
      ),
      decodeData: (json) => ClaimGasFeeEntity.fromJson(json),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ClaimGasFeeEntity>> getGasFeeTransfer({
    required String idNft,
    required String toAddress,
    required int type,
  }) async {
    final query = {
      'to_address': toAddress,
      'type': type,
    };

    final res = await client.request<ClaimGasFeeEntity>(
      route: GicVerseRoute(
        GicVerseEndpoint.getGasFeeTransfer,
        params: idNft,
      ),
      decodeData: (json) => ClaimGasFeeEntity.fromJson(json),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendTransferEmailOtp() async {
    final res = await client.request<RequestOtpEntity>(
      route: GicVerseRoute(GicVerseEndpoint.sendTransferEmailOtp),
      decodeData: (data) => RequestOtpEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendTransferSmsOtp({
    required int type,
  }) async {
    final body = {
      "type": type,
    };

    final res = await client.request<RequestOtpEntity>(
      route: GicVerseRoute(GicVerseEndpoint.sendTransferSmsOtp),
      decodeData: (data) => RequestOtpEntity.fromJson(data),
      data: body,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> transferNft({
    required String idNft,
    required String smsOtpCode,
    required String emailOtpCode,
    required String toAddress,
    required int type, // 1 MM NFT, 2 Free NFT
  }) async {
    final data = {
      'to_address': toAddress,
      'sms_otp': smsOtpCode,
      'email_otp': emailOtpCode,
      'type': type,
    };

    final res = await client.requestIgnoreData(
      route: GicVerseRoute(
        GicVerseEndpoint.transferNft,
        params: idNft,
      ),
      data: data,
    );

    return res;
  }

  @override
  Future<Either<String?, List<MyFreeNftEntity>>> getMyFreeNftList({
    required int page,
    required int limit,
  }) async {
    final params = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<MyFreeNftEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMyFreeNfts),
      decodeData: (data) => MyFreeNftEntity.fromJson(data),
      queryParams: params,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<MonthSelectionEntity>>>
      getMonthSelection() async {
    final res = await client.requestList<MonthSelectionEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMonthSelection),
      decodeData: (data) => MonthSelectionEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MyNftClaimAllEntity>> getMyNftClaimAll({
    required String month,
    required String year,
  }) async {
    final params = {
      'month': month,
      'year': year,
    };

    final res = await client.request<MyNftClaimAllEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMyNftClaimAll),
      decodeData: (data) => MyNftClaimAllEntity.fromJson(data),
      queryParams: params,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> myNftClaimAll({
    required String year,
    required String month,
  }) async {
    final data = {
      'year': year,
      'month': month,
    };

    final res = await client.requestIgnoreData(
      route: GicVerseRoute(
        GicVerseEndpoint.myNftClaimAll,
      ),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MarketStatusEntity>> getMarketStatus() async {
    final res = await client.request<MarketStatusEntity>(
      route: GicVerseRoute(GicVerseEndpoint.getMarketStatus),
      decodeData: (data) => MarketStatusEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
