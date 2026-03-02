import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_entity.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class DashboardController extends GetxController {
  final isLoading = false.obs;

  final competitionList = RxList<CompetitionEntity>();

  final ICompetitionRepository repo;

  DashboardController(this.repo);

  @override
  void onInit() {
    getCompetitionList();

    super.onInit();
  }

  Future<void> getCompetitionList() async {
    isLoading.value = true;
    final res = await repo.getCompetitionList();
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => competitionList.value = r,
    );
  }
}
