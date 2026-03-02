import 'dart:io';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class GlobalErrorHandler {
  static void setup() {
    FlutterError.onError = handleError;
  }

  static void handleError(FlutterErrorDetails details) {
    final exception = details.exception;

    if (exception is HttpExceptionWithStatus) {
      // ignore image not found
      if (exception.statusCode == 404 || exception.statusCode == 403) {
        return Utils.dPrint(
          "HTTP ERROR ${exception.statusCode}: ${exception.uri}",
        );
      }
    }

    if (exception is SocketException) {
      // ignore Connection reset by peer
      if (exception.osError?.errorCode == 104 ||
          exception.osError?.errorCode == 103) {
        return Utils.dPrint(
          "Socket ERROR ${exception.osError?.errorCode}: ${exception.toString()}",
        );
      }
    }

    if (exception is HandshakeException) {
      if (exception.osError?.errorCode == -1) {
        return Utils.dPrint("Handshake ERROR: ${exception.osError?.message}");
      }
    }

    if (exception is PlatformException) {
      if (exception.code == 'photo_access_denied') {
        return errorSnackbar('error.cannotAccessPhoto'.tr);
      }

      if (exception.code == 'camera_access_denied') {
        return errorSnackbar('error.cannotAccessCamera'.tr);
      }
    }

    // if (exception is IOException) {
    // }
    //
    // if (exception is HttpException) {
    // }
    //
    // if (exception is PathNotFoundException) {
    // }
    //
    // if (exception is ProcessException) {
    // }
    //
    // if (exception is CertificateException) {
    // }
    //
    // if (exception is FileSystemException) {
    // }
    //
    // if (exception is TlsException) {
    // }
    //
    // if (exception is TimeoutException) {
    // }
    //
    // if (exception is RedirectException) {
    // }
    //
    // if (exception is InputTooLongException) {
    // }
    //
    // if (exception is PictureRasterizationException) {
    // }
    //
    // if (exception is FormatException) {
    // }
    //
    // if (exception is NetworkImageLoadException) {
    // }

    if (kDebugMode) {
      FlutterError.presentError(details);
    }

    if (kReleaseMode) {
      /// since the app is not actually crashing
      FirebaseCrashlytics.instance.recordFlutterError(details);
      // FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    }

    Utils.dPrint("GLOBAL ERROR: ${details.toString()}");
  }
}
