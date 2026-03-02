import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_prize_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_setting_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/competition_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/view/tnc_pdf_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class DetailController extends GetxController {
  final ICompetitionRepository repo;

  DetailController(this.repo);

  late String competitionId;

  final leaderboardKey = GlobalKey();

  final competitionBanner = Rxn<CompetitionSettingEntity>();
  final myAccount = Rxn<CompetitionParticipantEntity>();
  final prizes = RxList<CompetitionPrizeEntity>();
  final leaderBoardList = RxList<CompetitionParticipantEntity>();

  final isLoadingMyAccount = Rxn<bool>();
  final isLoadingLeaderboard = false.obs;
  final competitionTnc = Rxn();

  bool isLoggedIn() => Get.find<AuthTokenService>().isAuthenticated.value;

  @override
  void onInit() async {
    competitionId = CompetitionRoutes.getIdCompetition();
    if (competitionId.isEmpty) {
      Get.back();
      return;
    }

    loadData();
    getTnc();

    super.onInit();
  }

  void scrollToLeaderboard() {
    final ctx = leaderboardKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 750),
      );
    }
  }

  Future<void> loadData() async {
    competitionBanner.value = null;
    myAccount.value = null;
    leaderBoardList.clear();
    prizes.clear();

    getCompetitionBanner();
    getLeaderboard();
    getPrizes();
  }

  Future<void> getCompetitionBanner() async {
    final res = await repo.getCompetitionBanner(competitionId: competitionId);
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        competitionBanner.value = r;
        if (r.haveJoined) {
          getMyAccounts();
        }
      },
    );
  }

  Future<void> getLeaderboard() async {
    isLoadingLeaderboard.value = true;
    final res = await repo.getLeaderboard(competitionId: competitionId);
    isLoadingLeaderboard.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => leaderBoardList.value = r,
    );
  }

  Future<void> getMyAccounts() async {
    isLoadingMyAccount.value = true;
    final res = await repo.getMyAccounts(competitionId: competitionId);
    isLoadingMyAccount.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => myAccount.value = r,
    );
  }

  Future<void> getPrizes() async {
    final res = await repo.getPrizes(competitionId: competitionId);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => prizes.value = r,
    );
  }

  Future<void> onTapJoin() async {
    if (!isLoggedIn()) {
      await Get.toNamed(Routes.login);
      loadData();
      return;
    }

    CompetitionRoutes.goToJoin(idCompetition: competitionId);
  }

  Future<void> getTnc() async {
    final res = await repo.getPublicFile();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => competitionTnc.value = r.tncCompetition,
    );
  }

  Future<void> onTapShowTerms() async {
    await Get.to(
      () => TncPdfView(
        title: 'Trade Competition',
        url: competitionTnc.value,
      ),
    );
  }
}
