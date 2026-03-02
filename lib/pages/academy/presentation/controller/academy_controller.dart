import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/academy/data/academy_repository.dart';
import 'package:gic_mobile/pages/academy/domain/entity/class_entity.dart';
import 'package:gic_mobile/pages/academy/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/repository/faq_repository.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class AcademyController extends GetxController {
  final isShimmer = true.obs;
  final classList = RxList<ClassEntity>();

  final postBySlugCategoryNews = RxList<PostEntity>();

  final postBySlugCategoryDaily = RxList<PostEntity>();

  final postBySlugCategoryWebinar = RxList<PostEntity>();

  final faqLists = <FaqListEntity>[].obs;

// repo Api
  final IAcademyRepository academyRepo;
  final IFAQRepository faqRepo;

  AcademyController(
    this.academyRepo,
    this.faqRepo,
  );

  @override
  void onInit() {
    isShimmer.value = true;

    getPostBySlugCategoryNews();
    getPostBySlugCategoryDaily();
    getPostBySlugCategoryWebinar();
    getClassList();
    getFaq();

    AnalyticsHandler.logEvent(name: 'trc_gic_academy');

    super.onInit();
  }

  Future<void> getPostBySlugCategoryNews() async {
    final res = await academyRepo.getPost(prefix: 'news', page: 1);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => postBySlugCategoryNews.value = r,
    );
    isShimmer.value = false;
  }

  Future<void> getPostBySlugCategoryDaily() async {
    final res = await academyRepo.getPost(prefix: 'dailies-analysis', page: 1);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => postBySlugCategoryDaily.value = r,
    );
    isShimmer.value = false;
  }

  Future<void> getPostBySlugCategoryWebinar() async {
    final res = await academyRepo.getPost(prefix: 'webinars', page: 1);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => postBySlugCategoryWebinar.value = r,
    );
    isShimmer.value = false;
  }

  Future<void> getFaq() async {
    final res = await faqRepo.getFaq(slugName: 'academies');
    res.fold(
      (l) => errorSnackbar(l),
      (r) => faqLists.value = r,
    );
  }

  void onTapShowMore({required String slug, required String title}) {
    AcademyRoutes.goToShowMorePost(slug: slug, title: title);
  }

  Future<void> getClassList() async {
    final res = await academyRepo.getClassList();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => classList.value = r,
    );
    isShimmer.value = false;
  }
}
