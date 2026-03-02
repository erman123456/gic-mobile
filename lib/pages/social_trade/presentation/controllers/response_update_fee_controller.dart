import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_repository.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/response_update_fee_detail_entity.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ResponseUpdateFeeController extends GetxController {
  late String id;

  final Rxn<ResponseUpdateFeeDetailEntity> detailData = Rxn();

  final ISocialTradeRepository repo;

  ResponseUpdateFeeController(this.repo);

  @override
  void onInit() {
    id = Get.arguments[SocialTradeRoutes.id].toString();
    if (id.isEmpty) {
      Get.back();
      return;
    }

    getNotificationFollowFee();

    super.onInit();
  }

  Future<void> getNotificationFollowFee() async {
    final res = await repo.getResponseUpdateFeeDetail(id: id);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailData.value = r,
    );
  }

  Future<void> agreeNotification() async {
    final res = await repo.approveUpdateFee(id: id);
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.back();
        successSnackbar('notification.followFee.message.agree'.tr);
      },
    );
  }

  Future<void> disagreeNotification() async {
    final res = await repo.rejectUpdateFee(id: id);
    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Get.back();
        successSnackbar('notification.followFee.message.disagree'.tr);
      },
    );
  }
}
