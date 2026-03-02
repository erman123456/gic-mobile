import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:gic_mobile/constants/app_configs.dart';
import 'package:gic_mobile/pages/error/logged_out_page.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/utils.dart';

class AuthInterceptor extends InterceptorsWrapper {
  final ApiClientService client;
  final AuthTokenService token;

  int _requestRepeatCounter = 0;

  AuthInterceptor(this.client, this.token);

  @override
  Future onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['no_auth'] as bool? ?? false) {
      return super.onRequest(options, handler);
    }

    // if not authenticated, don't check refresh token
    if (!token.isAuthenticated.value) {
      return super.onRequest(options, handler);
    }

    if (token.isExpired() &&
        _requestRepeatCounter <= AppConfigs.maxRepeatRequest) {
      client.instance.lock();
      // print('Lock request for refreshing token...');
      await token.isTokenRefreshed();
      client.instance.unlock();
      // print('Refresh token completed!');
    }

    options.headers['Authorization'] = "Bearer ${token.accessToken ?? ''}";

    return super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (response.statusCode == 200) {
      _requestRepeatCounter = 0;
    }

    return super.onResponse(response, handler);
  }

  @override
  Future<void> onError(DioError err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      if (_requestRepeatCounter < AppConfigs.maxRepeatRequest) {
        client.instance.lock();
        Utils.dPrint('Lock request for refreshing token...');
        if (!(await token.isTokenRefreshed())) {
          showLoggedOutPage();
          return;
        }
        client.instance.unlock();
        Utils.dPrint('Refresh token completed!');
      } else {
        showLoggedOutPage();
      }
    }

    super.onError(err, handler);
  }

  Future<void> showLoggedOutPage() async {
    await Utils.setLogoutState();
    Utils.getBackToMain(thenToHome: true);
    Get.to(() => const LoggedOutPage());
  }
}
