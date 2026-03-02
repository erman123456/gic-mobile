import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_history_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_open_trade_entity.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class MyAccountController extends GetxController {
  late String competitionId;

  final userData = Rxn<CompetitionParticipantEntity>();
  final tradeAccountDetail = Rxn<AccountDetailEntity>();

  String get accountNumber =>
      userData.value?.competitionTradeAccount.accountNumber.toString() ?? "";

  late RefreshControllerHelper<CompetitionTradeOpenPositionEntity>
      openPositionRefresh =
      RefreshControllerHelper<CompetitionTradeOpenPositionEntity>(
    loadList: (page) async {
      // nunggu dapat account number tiap 1 detik
      while (accountNumber.isEmpty) {
        await Utils.delay();
      }

      return repo.openPositionList(
        accountNumber: accountNumber,
        page: page,
        typeId: 1,
      );
    },
  );

  late RefreshControllerHelper<CompetitionTradeHistoryEntity> historyRefresh =
      RefreshControllerHelper<CompetitionTradeHistoryEntity>(
    loadList: (page) async {
      // nunggu dapat account number tiap 1 detik
      while (accountNumber.toString().isEmpty) {
        await Utils.delay();
      }

      return repo.tradeHistoryList(
        accountNumber: accountNumber,
        page: page,
        typeId: 1,
      );
    },
  );

  final ICompetitionRepository repo;

  MyAccountController(this.repo);

  @override
  void onInit() {
    competitionId = CompetitionRoutes.getIdCompetition();
    if (competitionId.isEmpty) {
      Get.back();
      return;
    }

    loadData();

    super.onInit();
  }

  @override
  void dispose() {
    openPositionRefresh.refreshCtrl.dispose();
    historyRefresh.refreshCtrl.dispose();

    super.dispose();
  }

  Future<void> loadData() async {
    userData.value = null;
    tradeAccountDetail.value = null;

    getAccountDetail().then((_) {
      getTradeAccountDetail();
    });

    if (!openPositionRefresh.refreshCtrl.initialRefresh) {
      openPositionRefresh.requestRefresh();
      historyRefresh.requestRefresh();
    }
  }

  Future<void> getAccountDetail() async {
    final res = await repo.getMyAccounts(competitionId: competitionId);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => userData.value = r,
    );
  }

  Future<void> getTradeAccountDetail() async {
    final userDataValue = userData.value;
    if (userDataValue == null) {
      return;
    }

    final res = await repo.tradeAccountDetails(
      loginNumber:
          userDataValue.competitionTradeAccount.accountNumber.toString(),
      typeId: 1,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => tradeAccountDetail.value = r,
    );
  }

  Future<void> onTapReset() async {
    await CompetitionRoutes.goToResetEquity(idCompetition: competitionId);
  }
}
