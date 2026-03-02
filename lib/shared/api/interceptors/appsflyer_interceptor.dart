import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:hive_flutter/adapters.dart';

class AppsflyerInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final box = Hive.box('gic');
    final appsFlyerToken = box.get(PrefKey.appsflyerToken);

    options.headers['appsflyer'] = appsFlyerToken ?? '';
    options.headers['os'] = Platform.operatingSystem;

    return super.onRequest(options, handler);
  }
}
