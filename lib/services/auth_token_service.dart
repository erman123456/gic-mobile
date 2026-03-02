import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/login/domain/entity/token_data.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AuthTokenService extends GetxService {
  static AuthTokenService get to => Get.find();
  
  final box = Hive.box('gic');
  final isAuthenticated = false.obs;

  bool get isAuthenticatedValue => isAuthenticated.value;

  // jangan pk Get.find(). Ini perlu instance client baru.
  final _dio = Dio(BaseOptions(baseUrl: AppConfigs.portalBaseUrl));

  String? accessToken;
  String? refreshToken;
  late int expiredTime;

  AuthTokenService() {
    expiredTime = box.get(PrefKey.tokenExpiredTime) ?? 0;
    accessToken = box.get(PrefKey.accessToken);
    refreshToken = box.get(PrefKey.refreshToken);

    isAuthenticated.value = box.get(PrefKey.accessToken) != null;
  }

  Future<bool> isTokenRefreshed() async {
    if (refreshToken == null) {
      return false;
    }

    final refreshResult = await _dio.post<Map<String, dynamic>>(
      '/auth/refresh-token',
      data: {'refresh_token': refreshToken},
    );

    if (refreshResult.data == null) {
      clearToken();
      return false;
    }

    final tokenRes = ResponseWrapper<ApiResponse<TokenData>>.init(
      create: () => ApiResponse<TokenData>(
        decodeData: (data) => TokenData.fromJson(data),
      ),
      json: refreshResult.data,
    ).response;

    if (tokenRes.status != ApiResponse.statusSuccess) {
      clearToken();
      return false;
    }

    // klo tokenRes.error == false, pasti ada data-nya
    final tokenData = tokenRes.data!;
    final expiredInMillisecond = tokenData.expiresIn * 1000; // expires to milli

    expiredTime = DateTime.now().millisecondsSinceEpoch + expiredInMillisecond;
    accessToken = tokenData.accessToken;
    refreshToken = tokenData.refreshToken;

    box.put(PrefKey.tokenExpiredTime, expiredTime);
    box.put(PrefKey.accessToken, accessToken);
    box.put(PrefKey.refreshToken, refreshToken);

    return true;
  }

  bool isExpired() {
    return DateTime.now().millisecondsSinceEpoch > expiredTime;
  }

  Future<void> setToken({
    required int expiresIn,
    required String accessToken,
    required String refreshToken,
  }) async {
    final expiredInMillisecond = expiresIn * 1000; // expires to milli
    final expiredTime =
        DateTime.now().millisecondsSinceEpoch + expiredInMillisecond;

    this.expiredTime = expiredTime;
    this.accessToken = accessToken;
    this.refreshToken = refreshToken;

    box.put(PrefKey.tokenExpiredTime, expiredTime);
    box.put(PrefKey.accessToken, accessToken);
    box.put(PrefKey.refreshToken, refreshToken);

    isAuthenticated.value = true;
  }

  Future<void> clearToken() async {
    expiredTime = 0;
    accessToken = null;
    refreshToken = null;

    box.delete(PrefKey.tokenExpiredTime);
    box.delete(PrefKey.accessToken);
    box.delete(PrefKey.refreshToken);

    isAuthenticated.value = false;
  }

  /// Call [callback] if [isAuthenticated] is true and then call it again when
  /// [isAuthenticated] is set to true
  void onAuthenticated(VoidCallback callback) {
    if (isAuthenticated.value) {
      callback();
    }

    isAuthenticated.listen((val) {
      if (val) {
        callback();
      }
    });
  }
}
