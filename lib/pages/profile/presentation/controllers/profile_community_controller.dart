import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/profile/data/repo/profile_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/social_media_entity.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProfileCommunityController extends GetxController {
  final isLoading = true.obs;

  final communityList = RxList<CommunityAndSocialMediaEntity>();
  final sosmedList = RxList<CommunityAndSocialMediaEntity>();

  final IProfileRepository repo;

  ProfileCommunityController(this.repo);

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_komunitas');

    Future.wait([
      getCommunityLink(),
      getSosmedLink(),
    ]).then(
      (_) => isLoading.value = false,
    );

    super.onInit();
  }

  Future<void> getCommunityLink() async {
    final res = await repo.getCommunity();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => communityList.value = r,
    );
  }

  Future<void> getSosmedLink() async {
    final res = await repo.getSocialMedia();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => sosmedList.value = r,
    );
  }
}
