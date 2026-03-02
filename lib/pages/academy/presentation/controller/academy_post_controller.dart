import 'package:get/get.dart';
import 'package:gic_mobile/pages/academy/data/academy_repository.dart';
import 'package:gic_mobile/pages/academy/domain/entity/post_entity.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class AcademyPostController extends GetxController {
  final postList = RxList<PostEntity>();
  final slug = ''.obs;
  final title = ''.obs;

// repo Api
  final IAcademyRepository postRepo;

  AcademyPostController({required this.postRepo});

  late RefreshControllerHelper<PostEntity> postListHelper =
      RefreshControllerHelper<PostEntity>(
    initialRefresh: false,
    loadList: (page) => postRepo.getPost(prefix: slug.value, page: page),
  );

  @override
  void onInit() {
    slug.value = AcademyRoutes.getSlug();
    title.value = AcademyRoutes.getTitle();
    if (slug.isEmpty || title.isEmpty) {
      errorSnackbar('Parameter not satisfied');
      return;
    }
    postListHelper.refresh();
    _postList();
    super.onInit();
  }

  Future<void> _postList() async {
    final res = await postRepo.getPost(prefix: slug.value, page: 1);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => postList.value = r,
    );
  }
}
