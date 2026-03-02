import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/data/repo/support_repository.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProfileSupportController extends GetxController {
  final faq = ''.obs;
  final whatsapp = ''.obs;
  final privacyPolicy = ''.obs;

  final ISupportRepository supportRepo;

  ProfileSupportController({required this.supportRepo});

  @override
  void onInit() {
    profileSupport();

    super.onInit();
  }

  Future<void> profileSupport() async {
    final getSupportData = await supportRepo.getProfileSupport();
    getSupportData.fold(
      (l) => errorSnackbar(l),
      (r) => whatsapp.value = r.whatsapp,
    );

    final getFaq = await supportRepo.getFaq();
    getFaq.fold(
      (l) => errorSnackbar(l),
      (r) => faq.value = r.description,
    );

    final getPrivacyPolicy = await supportRepo.getPrivacyPolicy();
    getPrivacyPolicy.fold(
      (l) => errorSnackbar(l),
      (r) => privacyPolicy.value = r.description,
    );
  }
}
