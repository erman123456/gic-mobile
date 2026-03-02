import 'package:get/get.dart';
import 'package:gic_mobile/pages/academy/bindings/academy_binding.dart';
import 'package:gic_mobile/pages/academy/presentation/view/academy_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/activities/activities_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/activities/histories_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/detail/detail_class_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/detail/show_more_class_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/post/show_more_post_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/register/register_view.dart';
import 'package:gic_mobile/pages/academy/presentation/view/web_view/web_view_academy.dart';
import 'package:gic_mobile/pages/webinar/bindings/webinar_activities_binding.dart';
import 'package:gic_mobile/pages/webinar/bindings/webinar_binding.dart';
import 'package:gic_mobile/pages/webinar/presentation/views/webinar_activities_view.dart';
import 'package:gic_mobile/pages/webinar/presentation/views/webinar_detail_view.dart';
import 'package:gic_mobile/pages/webinar/presentation/views/webinar_register_view.dart';

class AcademyRoutes {
  const AcademyRoutes._();

  static String classIdArg = "classId";
  static String scheduleIdArg = "scheduleId";
  static String classTitleArg = "classTitle";
  static String slugArg = "slug";
  static String titleArg = "title";
  static String webinarIdArg = "webinarId";

  static String getClassId() => Get.arguments?[classIdArg] ?? '';

  static String getScheduleId() => Get.arguments?[scheduleIdArg] ?? '';

  static String getClassTitle() => Get.arguments?[classTitleArg] ?? '';

  static String getSlug() => Get.arguments?[slugArg] ?? '';

  static String getTitle() => Get.arguments?[titleArg] ?? '';

  static String getWebinarId() => Get.arguments?[webinarIdArg] ?? '';

  static const main = "/academy";
  static const _detail = "/detail";
  static const _webAcademy = "/webAcademy";
  static const _activityList = "/activityList";
  static const _showMorePostView = "/showMorePostView";
  static const _showMoreClassView = "/showMoreClassView";
  static const _registerView = "/registerView";
  static const _historiesView = "/historiesView";
  static const _webinarActivities = "/webinarActivities";
  static const _webinarActivitiesDetail = "/webinarActivitiesDetail";
  static const _webinarRegister = "/register";

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToDetailClass({
    required String classId,
    required String classTitle,
  }) async {
    return await Get.toNamed(
      main + _detail,
      arguments: {
        classIdArg: classId,
        classTitleArg: classTitle,
      },
    );
  }

  static Future<dynamic> goToWebAcademy({
    required String title,
    required String initialUrl,
  }) async {
    return await Get.toNamed(
      main + _webAcademy,
      arguments: {
        'title': title,
        'initialUrl': initialUrl,
      },
    );
  }

  static Future<dynamic> goToHistories() async {
    return await Get.toNamed(
      main + _historiesView,
    );
  }

  static Future<dynamic> goToActivities() async {
    return await Get.toNamed(
      main + _activityList,
    );
  }

  static Future<dynamic> goToWebinarActivities() async {
    return await Get.toNamed(
      main + _webinarActivities,
    );
  }

  static Future<dynamic> goToWebinarActivitiesDetail({
    required String webinarId,
  }) async {
    return await Get.toNamed(main + _webinarActivitiesDetail,
        arguments: {webinarIdArg: webinarId});
  }

  static Future<dynamic> goToWebinarRegister({
    required String webinarId,
  }) async {
    return await Get.toNamed(
      main + _webinarActivitiesDetail + _webinarRegister,
      arguments: {webinarIdArg: webinarId},
    );
  }

  static Future<dynamic> goToShowMorePost({
    required String slug,
    required String title,
  }) async {
    return await Get.toNamed(main + _showMorePostView,
        arguments: {slugArg: slug, titleArg: title});
  }

  static Future<dynamic> goToShowMoreClass({
    required String title,
  }) async {
    return await Get.toNamed(main + _showMoreClassView,
        arguments: {'title': title});
  }

  static Future<dynamic> goToRegisterView({
    required String classId,
    required String scheduleId,
    required String classTitle,
  }) async {
    return await Get.toNamed(main + _registerView, arguments: {
      classIdArg: classId,
      scheduleIdArg: scheduleId,
      classTitleArg: classTitle
    });
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const AcademyView(),
      binding: AcademyBinding(),
      children: [
        GetPage(
          name: _detail,
          page: () => const DetailClassView(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _webAcademy,
          page: () => const WebViewAcademy(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _activityList,
          page: () => const ActivitiesView(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _historiesView,
          page: () => const HistoriesView(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _showMorePostView,
          page: () => const ShowMorePostView(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _showMoreClassView,
          page: () => const ShowMoreClassView(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _registerView,
          page: () => const RegisterView(),
          binding: AcademyBinding(),
        ),
        GetPage(
          name: _webinarActivities,
          page: () => const WebinarActivitiesView(),
          binding: WebinarActivitiesBinding(),
        ),
        GetPage(
          name: _webinarActivitiesDetail,
          page: () => const WebinarDetailView(),
          binding: WebinarBinding(),
          children: [
            GetPage(
              name: _webinarRegister,
              page: () => const WebinarRegisterView(),
            ),
          ],
        ),
      ],
    );
  }
}
