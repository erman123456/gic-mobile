import 'package:get/get.dart';
import 'package:gic_mobile/pages/notification/bindings/notification_detail_binding.dart';
import 'package:gic_mobile/pages/notification/presentation/views/detail_view.dart';
import 'package:gic_mobile/pages/notification/presentation/views/global_notification_detail_view.dart';

class NotificationRoutes {
  const NotificationRoutes._();

  static String argId = 'id';
  static int? getId() => Get.arguments?[argId];

  static const main = "/notification";

  static const detail = "/detail";
  static const global = "/global";

  // enggak bisa ke main
  // static Future<dynamic> goToMain() async {
  //   return await Get.toNamed(main);
  // }

  static Future<dynamic> goToHistoryDetail({
    required int id,
  }) async {
    return await Get.toNamed(
      main + detail,
      arguments: {
        argId: id,
      },
    );
  }

  static Future<dynamic> goToHistoryDetailGlobal({
    required int id,
  }) async {
    return await Get.toNamed(
      main + detail + global,
      arguments: {
        argId: id,
      },
    );
  }

  static GetPage getPage() {
    return GetPage(
      name: main + detail,
      page: () => const DetailNotification(),
      binding: NotificationDetailBinding(),
      children: [
        GetPage(
          name: global,
          page: () => const GlobalNotificationDetailView(),
          binding: NotificationDetailBinding(),
        )
      ]
    );
  }
}