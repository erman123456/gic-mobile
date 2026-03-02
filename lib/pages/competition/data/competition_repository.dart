import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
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
import 'package:gic_mobile/pages/fund_transfer/data/fund_transfer_provider.dart';
import 'package:gic_mobile/pages/fund_transfer/domain/entity/fund_transfer_account_entity.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_provider.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';

import 'competition_provider.dart';

abstract class ICompetitionRepository {
  Future<Either<String?, List<CompetitionEntity>>> getCompetitionList();

  Future<Either<String?, List<CompetitionHistoryEntity>>> getHistory();

  Future<Either<String?, CompetitionHistoryDiagramEntity>> getHistoryDiagram();

  Future<Either<String?, CompetitionSettingEntity>> getCompetitionBanner({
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

  Future<Either<String?, List<FundTransferAccountEntity>>>
      getFundTransferAccount();

  Future<Either<String?, InfoGuideEntity>> getInfoCategory();

  Future<Either<String?, PublicFileEntity>> getPublicFile();

  Future<Either<String?, AccountDetailEntity>> tradeAccountDetails({
    required String loginNumber,
    required int typeId,
  });

  Future<Either<String?, List<CompetitionTradeHistoryEntity>>>
      tradeHistoryList({
    required String accountNumber,
    required int typeId,
    required int page,
  });

  Future<Either<String?, List<CompetitionTradeOpenPositionEntity>>>
      openPositionList({
    required String accountNumber,
    required int typeId,
    int page = 1,
  });
}

class CompetitionRepository implements ICompetitionRepository {
  final ICompetitionProvider provider;
  final IFundTransferProvider fundTransferProvider;
  final IInfoGuideProvider infoGuideProvider;
  final IPublicFileProvider publicFileProvider;
  final IGicTradeProvider gicTradeProvider;

  CompetitionRepository(
    this.provider,
    this.fundTransferProvider,
    this.infoGuideProvider,
    this.publicFileProvider,
    this.gicTradeProvider,
  );

  @override
  Future<Either<String?, List<CompetitionEntity>>> getCompetitionList() {
    return provider.getCompetitionList();
  }

  @override
  Future<Either<String?, List<CompetitionHistoryEntity>>> getHistory() {
    return provider.getHistory();
  }

  @override
  Future<Either<String?, CompetitionHistoryDiagramEntity>> getHistoryDiagram() {
    return provider.getHistoryDiagram();
  }

  @override
  Future<Either<String?, CompetitionSettingEntity>> getCompetitionBanner({
    required String competitionId,
  }) {
    return provider.getInfo(competitionId: competitionId);
  }

  @override
  Future<Either<String?, List<CompetitionParticipantEntity>>> getLeaderboard({
    required String competitionId,
  }) {
    return provider.getLeaderboard(competitionId: competitionId);
  }

  @override
  Future<Either<String?, List<CompetitionCategoryEntity>>> getCategory({
    required String competitionId,
  }) {
    return provider.getCategory(competitionId: competitionId);
  }

  @override
  Future<Either<String?, List<CompetitionPrizeEntity>>> getPrizes({
    required String competitionId,
  }) {
    return provider.getPrizes(competitionId: competitionId);
  }

  @override
  Future<Either<String?, List<CompetitionTradeAccountEntity>>>
      getCompetitionTradeAccount({
    required String competitionId,
  }) {
    return provider.getCompetitionTradeAccount(competitionId: competitionId);
  }

  @override
  Future<Either<String?, CompetitionParticipantEntity>> getMyAccounts({
    required String competitionId,
  }) {
    return provider.getMyAccounts(competitionId: competitionId);
  }

  @override
  Future<Either<String?, void>> joinCompetition({
    required String nickname,
    required String profileImagePath,
    required String accountNumber,
    required String competitionId,
  }) {
    return provider.joinCompetition(
      nickname: nickname,
      profileImagePath: profileImagePath,
      accountNumber: accountNumber,
      competitionId: competitionId,
    );
  }

  @override
  Future<Either<String?, CompetitionResetInfoEntity>> getResetInfo({
    required String competitionId,
  }) {
    return provider.getResetInfo(competitionId: competitionId);
  }

  @override
  Future<Either<String?, void>> resetAccount({
    required double amount,
    required String fromType,
    required String fromValue,
    required String toValue,
    required String competitionId,
  }) {
    return provider.resetAccount(
      amount: amount,
      fromType: fromType,
      fromValue: fromValue,
      toValue: toValue,
      competitionId: competitionId,
    );
  }

  @override
  Future<Either<String?, List<FundTransferAccountEntity>>>
      getFundTransferAccount() {
    return fundTransferProvider.getAccounts();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoCategory() async {
    return infoGuideProvider.getGuideInfo(slugName: 'competition-category');
  }

  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() async {
    return publicFileProvider.getPublicFile();
  }

  @override
  Future<Either<String?, AccountDetailEntity>> tradeAccountDetails({
    required String loginNumber,
    required int typeId,
  }) async {
    final res = await gicTradeProvider.getAccountDetails(
      loginNumber: loginNumber,
      typeId: typeId,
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
    return provider.tradeHistoryList(
      accountNumber: accountNumber,
      typeId: typeId,
      page: page,
    );
  }

  @override
  Future<Either<String?, List<CompetitionTradeOpenPositionEntity>>>
      openPositionList({
    required String accountNumber,
    required int typeId,
    int page = 1,
  }) async {
    return provider.openPositionList(
      accountNumber: accountNumber,
      typeId: typeId,
      page: page,
    );
  }
}
