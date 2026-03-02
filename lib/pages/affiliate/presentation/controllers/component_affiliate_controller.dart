import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/data/affiliate_repository.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/repository/faq_repository.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ComponentAffiliateController extends GetxController {
  final isShimmer = false.obs;
  final faqLists = <FaqListEntity>[].obs;

// get Level affiliate
  final levelAffiliate = [].obs;

// repo Api
  final IAffiliateRepository affiliateRepo;
  final IFAQRepository faqRepo;

  ComponentAffiliateController(
      {required this.affiliateRepo, required this.faqRepo});

  @override
  void onInit() {
    _getLevelAffiliate();
    _getFaq();

    super.onInit();
  }

  void onTapDetailAffiliate({required String level}) {
    Get.toNamed(
      AffiliateRoutes.main + AffiliateRoutes.detail,
      arguments: {
        'level': level,
      },
    );
  }

// implement API
// getLevel
  Future<void> _getLevelAffiliate() async {
    isShimmer.value = true;
    final res = await affiliateRepo.getLevel();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      levelAffiliate.value = r;
    });
    isShimmer.value = false;
  }

// end getLevel

  Future<void> _getFaq() async {
    final res = await faqRepo.getFaq(slugName: 'affiliates');
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      faqLists.value = r;
    });
  }
// end Trading Cashback

}
