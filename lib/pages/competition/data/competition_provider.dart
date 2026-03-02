import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_category_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_history_diagram_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_history_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_prize_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_reset_info_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_setting_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_account_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_history_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_open_trade_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum CompetitionEndpoint {
  getCompetitionList,
  getHistory,
  getHistoryDiagram,
  getInfo,
  getLeaderboard,
  getPrizes,
  getCategory,
  getCompetitionTradeAccount,
  getMyAccount,
  joinCompetition,
  getResetInfo,
  resetAccount,
  getOpenPosition,
  getHistoryTrade,
}

class CompetitionRoute implements ApiRouteConfigurable {
  final CompetitionEndpoint endpoint;

  CompetitionRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case CompetitionEndpoint.getCompetitionList:
        return RequestOptions(
          path: '/competition',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getHistory:
        return RequestOptions(
          path: '/competition/histories',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getHistoryDiagram:
        return RequestOptions(
          path: '/competition/histories/diagram',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getInfo:
        return RequestOptions(
          path: '/competition/info',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getLeaderboard:
        return RequestOptions(
          path: '/competition/leaderboard',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getCategory:
        return RequestOptions(
          path: '/competition/category',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getPrizes:
        return RequestOptions(
          path: '/competition/prize',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getCompetitionTradeAccount:
        return RequestOptions(
          path: '/competition/trade-account',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getMyAccount:
        return RequestOptions(
          path: '/competition/my-account',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.joinCompetition:
        return RequestOptions(
          path: '/competition/join',
          method: ApiMethod.post,
        );
      case CompetitionEndpoint.getResetInfo:
        return RequestOptions(
          path: '/competition/reset-equity-info',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.resetAccount:
        return RequestOptions(
          path: '/competition/reset',
          method: ApiMethod.post,
        );
      case CompetitionEndpoint.getOpenPosition:
        return RequestOptions(
          path: '/competition/my-account/open-position',
          method: ApiMethod.get,
        );
      case CompetitionEndpoint.getHistoryTrade:
        return RequestOptions(
          path: '/competition/my-account/histories',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class ICompetitionProvider {
  Future<Either<String?, List<CompetitionEntity>>> getCompetitionList();

  Future<Either<String?, List<CompetitionHistoryEntity>>> getHistory();

  Future<Either<String?, CompetitionHistoryDiagramEntity>> getHistoryDiagram();

  Future<Either<String?, CompetitionSettingEntity>> getInfo({
    required String competitionId,
  });

  Future<Either<String?, List<CompetitionParticipantEntity>>> getLeaderboard({
    required String competitionId,
  });

  Future<Either<String?, List<CompetitionCategoryEntity>>> getCategory({
    required String competitionId,
  });

  Future<Either<String?, List<CompetitionPrizeEntity>>> getPrizes({
    required String competitionId,
  });

  Future<Either<String?, List<CompetitionTradeAccountEntity>>>
      getCompetitionTradeAccount({
    required String competitionId,
  });

  Future<Either<String?, CompetitionParticipantEntity>> getMyAccounts({
    required String competitionId,
  });

  Future<Either<String?, void>> joinCompetition({
    required String nickname,
    required String profileImagePath,
    required String accountNumber,
    required String competitionId,
  });

  Future<Either<String?, CompetitionResetInfoEntity>> getResetInfo({
    required String competitionId,
  });

  Future<Either<String?, void>> resetAccount({
    required double amount,
    required String fromType,
    required String fromValue,
    required String toValue,
    required String competitionId,
  });

  Future<Either<String?, List<CompetitionTradeOpenPositionEntity>>>
      openPositionList({
    required String accountNumber,
    required int typeId,
    int page = 1,
  });

  Future<Either<String?, List<CompetitionTradeHistoryEntity>>>
      tradeHistoryList({
    required String accountNumber,
    required int typeId,
    required int page,
  });
}

class CompetitionProvider implements ICompetitionProvider {
  final ApiClientService client;

  CompetitionProvider(this.client);

  @override
  Future<Either<String?, List<CompetitionEntity>>> getCompetitionList() async {
    final res = await client.requestList<CompetitionEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getCompetitionList),
      decodeData: (data) => CompetitionEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionHistoryEntity>>> getHistory() async {
    final res = await client.requestList<CompetitionHistoryEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getHistory),
      decodeData: (data) => CompetitionHistoryEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, CompetitionHistoryDiagramEntity>>
      getHistoryDiagram() async {
    final res = await client.request<CompetitionHistoryDiagramEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getHistoryDiagram),
      decodeData: (data) => CompetitionHistoryDiagramEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, CompetitionSettingEntity>> getInfo({
    required competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };
    final res = await client.request<CompetitionSettingEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getInfo),
      decodeData: (data) => CompetitionSettingEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionParticipantEntity>>> getLeaderboard({
    required String competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };

    final res = await client.requestList<CompetitionParticipantEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getLeaderboard),
      decodeData: (data) => CompetitionParticipantEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionCategoryEntity>>> getCategory({
    required String competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };
    final res = await client.requestList<CompetitionCategoryEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getCategory),
      decodeData: (data) => CompetitionCategoryEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionPrizeEntity>>> getPrizes({
    required String competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };
    final res = await client.requestList<CompetitionPrizeEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getPrizes),
      decodeData: (data) => CompetitionPrizeEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionTradeAccountEntity>>>
      getCompetitionTradeAccount({
    required String competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };
    final res = await client.requestList<CompetitionTradeAccountEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getCompetitionTradeAccount),
      decodeData: (data) => CompetitionTradeAccountEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, CompetitionParticipantEntity>> getMyAccounts({
    required String competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };
    final res = await client.request<CompetitionParticipantEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getMyAccount),
      decodeData: (data) => CompetitionParticipantEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> joinCompetition({
    required String nickname,
    required String profileImagePath,
    required String accountNumber,
    required String competitionId,
  }) async {
    final formData = FormData.fromMap({
      'nickname': nickname,
      'profile_image': await Utils.multipartFileFromFilePath(profileImagePath),
      'account_number': accountNumber,
      'competition_id': competitionId,
    });

    final res = await client.requestIgnoreData(
      route: CompetitionRoute(CompetitionEndpoint.joinCompetition),
      data: formData,
      contentType: Headers.formUrlEncodedContentType,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, CompetitionResetInfoEntity>> getResetInfo({
    required String competitionId,
  }) async {
    final queryParam = {
      'competition_id': competitionId,
    };
    final res = await client.request<CompetitionResetInfoEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getResetInfo),
      decodeData: (data) => CompetitionResetInfoEntity.fromJson(data),
      queryParams: queryParam,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> resetAccount({
    required double amount,
    required String fromType,
    required String fromValue,
    required String toValue,
    required String competitionId,
  }) async {
    final data = {
      'from_type': fromType,
      'from_value': fromValue,
      'to_value': toValue,
      'amount': amount,
      'competition_id': competitionId,
    };

    final res = await client.requestIgnoreData(
      route: CompetitionRoute(CompetitionEndpoint.resetAccount),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionTradeOpenPositionEntity>>>
      openPositionList({
    required String accountNumber,
    required int typeId,
    int page = 1,
  }) async {
    final formData = ({
      'type': typeId,
      'limit': 10,
      'page': page,
    });
    final res = await client.requestRecords<CompetitionTradeOpenPositionEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getOpenPosition),
      decodeData: (data) => CompetitionTradeOpenPositionEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CompetitionTradeHistoryEntity>>>
      tradeHistoryList({
    required String accountNumber,
    required int typeId,
    required int page,
  }) async {
    final formData = ({
      'type': typeId,
      'limit': 10,
      'page': page,
    });
    final res = await client.requestRecords<CompetitionTradeHistoryEntity>(
      route: CompetitionRoute(CompetitionEndpoint.getHistoryTrade),
      decodeData: (data) => CompetitionTradeHistoryEntity.fromJson(data),
      queryParams: formData,
    );

    return res.leftMap((l) => l?.message);
  }
}
