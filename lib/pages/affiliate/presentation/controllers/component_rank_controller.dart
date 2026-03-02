import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/rank_detail_entity.dart';
import 'package:gic_mobile/pages/common/repository/faq_repository.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ComponentRankController extends GetxController {
  final rankData = Rxn<RankDetailEntity>();

  final IAffiliateRepository affiliateRepo;
  final IFAQRepository faqRepo;

  ComponentRankController({
    required this.affiliateRepo,
    required this.faqRepo,
  });

  @override
  void onInit() {
    getRank();

    super.onInit();
  }

  Future<void> getRank() async {
    final res = await affiliateRepo.getRank();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => rankData.value = r,
    );
  }
}
