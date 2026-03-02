import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/data/competition_repository.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_history_diagram_entity.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_history_entity.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class HistoryController extends GetxController {
  final isLoading = false.obs;

  final listHistory = RxList<CompetitionHistoryEntity>();

  final graphData = Rxn<CompetitionHistoryDiagramEntity>();

  final ICompetitionRepository repo;

  HistoryController(this.repo);

  @override
  void onInit() {
    getHistory();
    getHistoryDiagram();

    super.onInit();
  }

  Future<void> getHistory() async {
    isLoading.value = true;
    final res = await repo.getHistory();
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => listHistory.value = r,
    );
  }

  Future<void> getHistoryDiagram() async {
    isLoading.value = true;
    final res = await repo.getHistoryDiagram();
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => graphData.value = r,
    );
  }
}
