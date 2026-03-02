import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:wakelock/wakelock.dart';

import 'app_binding.dart';
import 'constants/constants.dart';
import 'config/global_error_handler.dart';
import 'lang/localization.g.dart' as gen_localization;
import 'routes/app_pages.dart';
import 'services/language_service.dart';
import 'shared/alice_utils.dart';
import 'shared/logger_utils.dart';

import 'package:hive_flutter/hive_flutter.dart';

Future<void> hiveInit() async {
  await Hive.initFlutter();
  await Hive.openBox('gic');
}

Future<void> main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    GlobalErrorHandler.setup();

    await _init();
    runApp(AppWidget());
  }, (error, stackTrace) {
    GlobalErrorHandler.handleError(
      FlutterErrorDetails(exception: error, stack: stackTrace),
    );
  });
}

Future<void> _init() async {
  await hiveInit();
  // WidgetsFlutterBinding.ensureInitialized();
  if (kDebugMode) {
    print('activating wakelock in debug');
    Wakelock.enable();
  }

  if (kDebugMode) {
    AliceUtils.instance.setup();
  }

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    // DeviceOrientation.landscapeRight,
    // DeviceOrientation.landscapeLeft,
  ]);

  // set status bar text color based on os
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Platform.isIOS ? Brightness.light : Brightness.dark,
    ),
  );

  // AppWidget perlu langService, jadi initialize di sini
  Get.put(LanguageService());
}

class AppWidget extends StatelessWidget {
  final langService = Get.find<LanguageService>();

  AppWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => dismissKeyboardOnTap(context),
      child: ScreenUtilInit(
        designSize: const Size(360, 640),
        minTextAdapt: true,
        splitScreenMode: false,
        builder: (_, __) => GetMaterialApp(
          navigatorKey: AliceUtils.instance.alice?.getNavigatorKey(),
          enableLog: kDebugMode,
          debugShowCheckedModeBanner: kDebugMode,
          logWriterCallback: kDebugMode ? Logger.write : null,
          initialRoute: AppPages.initial,
          getPages: AppPages.routes,
          initialBinding: AppBinding(),
          defaultTransition: Transition.cupertino,
          unknownRoute: AppPages.unknownRoute,
          locale: Locale(langService.currLang.value, ''),
          fallbackLocale: const Locale('en', ''),
          translations: gen_localization.Localization(),
          localizationsDelegates: const [
            GlobalWidgetsLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            DefaultCupertinoLocalizations.delegate,
            DefaultMaterialLocalizations.delegate,
            // RefreshLocalizations.delegate,
          ],
          supportedLocales: gen_localization.Localization()
              .keys
              .keys
              .map((e) => Locale(e, ''))
              .toList(),
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          builder: (ctx, widget) {
            // ScreenUtil.setContext(ctx);
            final mediaQuery = MediaQuery(
              data: MediaQuery.of(ctx).copyWith(textScaleFactor: 1.0),
              child: widget!,
            );

            if (kDebugMode) {
              Widget iconBtn({
                required IconData icon,
                required VoidCallback onTap,
              }) =>
                  Icon(icon)
                      .padding(all: 4)
                      .ripple()
                      .gestures(onTap: onTap)
                      .decorated(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      );

              return Stack(
                children: [
                  mediaQuery,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      iconBtn(
                        icon: Icons.bug_report,
                        onTap: () => AliceUtils.instance.alice?.showInspector(),
                      ),
                      const SizedBox(width: 8),
                      iconBtn(
                        onTap: () => errorSnackbar('app_time_stats: avg=3212.51ms min=2.27ms max=173296.55ms count=54'),
                        icon: Icons.warning,
                      ),
                    ],
                  ).opacity(.2).alignment(Alignment.topCenter).safeArea(),
                ],
              );
            }

            return mediaQuery;
          },
        ),
      ),
    );
  }

  void dismissKeyboardOnTap(BuildContext ctx) {
    final currentFocus = FocusScope.of(ctx);

    if (!currentFocus.hasPrimaryFocus) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
