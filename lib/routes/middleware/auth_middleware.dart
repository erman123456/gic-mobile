import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';

class EnsureAuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final isAuthenticated = AuthTokenService.to.isAuthenticatedValue;
    if (isAuthenticated) {
      return null;
    }

    return const RouteSettings(name: Routes.login);
  }
}

// class EnsureNotAuthedMiddleware extends GetMiddleware {
//   @override
//   RouteSettings? redirect(String? route) {
//     final isAuthenticated = AuthTokenService.to.isAuthenticatedValue;
//     if (!isAuthenticated) {
//       // TODO: fix get back to home
//       Future.delayed(const Duration(seconds: 1)).then(
//         (_) => Utils.getBackToMain(),
//       );
//       return null;
//     }
//
//     return null;
//   }
// }
