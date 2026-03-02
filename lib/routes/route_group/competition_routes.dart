import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/bindings/competition_binding.dart';
import 'package:gic_mobile/pages/competition/bindings/detail_binding.dart';
import 'package:gic_mobile/pages/competition/bindings/history_binding.dart';
import 'package:gic_mobile/pages/competition/bindings/join_binding.dart';
import 'package:gic_mobile/pages/competition/bindings/my_account_binding.dart';
import 'package:gic_mobile/pages/competition/bindings/reset_equity_binding.dart';
import 'package:gic_mobile/pages/competition/presentation/views/dashboard/dashboard_competition_view.dart';
import 'package:gic_mobile/pages/competition/presentation/views/detail/detail_competition_view.dart';
import 'package:gic_mobile/pages/competition/presentation/views/history/history_view.dart';
import 'package:gic_mobile/pages/competition/presentation/views/join/join_view.dart';
import 'package:gic_mobile/pages/competition/presentation/views/my_account/my_account_view.dart';
import 'package:gic_mobile/pages/competition/presentation/views/my_account/reset_view.dart';
import 'package:gic_mobile/routes/middleware/auth_middleware.dart';

class CompetitionRoutes {
  const CompetitionRoutes._();

  static String argIdCompetition = 'idCompetition';

  static String getIdCompetition() => Get.arguments?[argIdCompetition] ?? '';

  static const main = "/competition";
  static const _history = "/history";
  static const _detail = "/detail";
  static const _join = "/join";
  static const _myAccount = "/my-account";
  static const _reset = "/reset";

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToHistory() async {
    return await Get.toNamed(main + _history);
  }

  static Future<dynamic> goToDetail({required String idCompetition}) async {
    return await Get.toNamed(
      main + _detail,
      arguments: {argIdCompetition: idCompetition},
    );
  }

  static Future<dynamic> goToJoin({required String idCompetition}) async {
    return await Get.toNamed(
      main + _join,
      arguments: {argIdCompetition: idCompetition},
    );
  }

  static Future<dynamic> goToMyAccount({required String idCompetition}) async {
    return await Get.toNamed(
      main + _myAccount,
      arguments: {argIdCompetition: idCompetition},
    );
  }

  static Future<dynamic> goToResetEquity({
    required String idCompetition,
  }) async {
    return await Get.toNamed(
      main + _myAccount + _reset,
      arguments: {argIdCompetition: idCompetition},
    );
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const DashboardCompetitionView(),
      binding: CompetitionBinding(),
      children: [
        GetPage(
          name: _history,
          page: () => const HistoryView(),
          binding: HistoryBinding(),
          middlewares: [EnsureAuthMiddleware()],
        ),
        GetPage(
          name: _detail,
          page: () => const DetailCompetitionView(),
          binding: DetailBinding(),
        ),
        GetPage(
          name: _join,
          page: () => const JoinView(),
          binding: JoinBinding(),
          middlewares: [EnsureAuthMiddleware()],
        ),
        GetPage(
          name: _myAccount,
          page: () => const MyAccountView(),
          binding: MyAccountBinding(),
          middlewares: [EnsureAuthMiddleware()],
          children: [
            GetPage(
              name: _reset,
              page: () => const ResetView(),
              binding: ResetEquityBinding(),
              middlewares: [EnsureAuthMiddleware()],
            ),
          ],
        ),
      ],
    );
  }
}
