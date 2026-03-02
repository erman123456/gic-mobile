import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/adapter.dart';
import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' show Get, GetxService;
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/alice_utils.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/api/decodable.dart';
import 'package:gic_mobile/shared/api/interceptors/appsflyer_interceptor.dart';
import 'package:gic_mobile/shared/api/interceptors/auth_interceptor.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ApiClientService extends GetxService {
  final AuthTokenService authTokenService;

  late Dio instance;
  late BaseOptions options;

  ApiClientService(String baseUrl, this.authTokenService) {
    options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: 60 * 1000, // 60 seconds
      receiveTimeout: 60 * 1000,
    );
    instance = Dio(options);

    instance.interceptors.add(AuthInterceptor(this, authTokenService));
    instance.interceptors.add(AppsflyerInterceptor());

    final aliceDioInterceptor = AliceUtils.instance.alice?.getDioInterceptor();
    if (aliceDioInterceptor != null) {
      instance.interceptors.add(aliceDioInterceptor);
    }

    if (kDebugMode) {
      // skip certificate
      (instance.httpClientAdapter as DefaultHttpClientAdapter)
          .onHttpClientCreate = (HttpClient client) {
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      };
    }
  }

  Future<Response> rawRequest({
    required ApiRouteConfigurable route,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};
    config.responseType = ResponseType.bytes;

    try {
      final response = await instance.fetch(config);

      if (response.statusCode == 200) {
        return response;
      }
    } on DioError catch (err) {
      final defaultMessage = _jsonMessage(
        'Request failed with status code: ${err.response?.statusCode ?? 'NULL'}',
      );

      throw ErrorResponse.fromJson(defaultMessage);
    }

    throw ErrorResponse.fromJson(_jsonMessage('Something went wrong'));
  }

  /// Request without handling error response
  Future<ResponseWrapper<T>> rawJsonRequest<T extends Decodable>({
    required ApiRouteConfigurable route,
    required Create<T> create,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};

    try {
      final response = await instance.fetch<Map<String, dynamic>>(config);
      final responseData = response.data;

      if (response.statusCode == 200) {
        return ResponseWrapper.init(create: create, json: responseData);
      }
    } on DioError catch (err) {
      final defaultMessage = _jsonMessage(
        'Request failed with status code: ${err.response?.statusCode ?? 'NULL'}',
      );

      throw ErrorResponse.fromJson(defaultMessage);
    }

    throw ErrorResponse.fromJson(_jsonMessage('Something went wrong'));
  }

  Map<String, String> _jsonMessage(String message) => {'message': message};

  /// auto handle error & auto parse data to Model
  Future<Either<ErrorResponse?, T>> request<T>({
    required ApiRouteConfigurable route,
    required DecodeData<T>? decodeData,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};

    try {
      final response = await instance.fetch<Map<String, dynamic>>(config);
      final responseData = response.data;

      if (response.statusCode == 200) {
        final res = ResponseWrapper<ApiResponse<T>>.init(
          create: () =>
              ApiResponse<T>(decodeData: (data) => decodeData?.call(data)),
          json: responseData,
        );
        final response = res.response;

        if (response.status == ApiResponse.statusFail &&
            response.message != null) {
          return Left(
            ErrorResponse(
              message: response.message,
              dataFail: response.dataFail,
            ),
          );
        }

        final resData = response.data;
        if (resData == null) {
          return Left(handleLeftError(
            err: null,
            reason: "Null Data. path: ${config.path}",
            errorCode: 'NULL DATA',
          ));
        }

        return Right(resData);
      }
    } on DioError catch (err) {
      if (err.type == DioErrorType.connectTimeout) {
        return Left(handleLeftError(
          err: err,
          reason: "Timeout. path: ${config.path}",
          errorCode: 'TIMEOUT',
        ));
      }

      return Left(handleLeftError(
        err: err,
        reason: "DioError. path: ${config.path}",
        errorCode: err.response?.statusCode.toString() ?? '00',
      ));
    } on TypeError catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "TypeError. path: ${config.path}",
        errorCode: 'TYPE',
      ));
    } on SocketException catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "SocketException. path: ${config.path}",
        errorCode: 'SOCKET',
      ));
    } on Exception catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "Exception. path: ${config.path}",
        errorCode: 'GENERAL',
      ));
    }

    return Left(ErrorResponse(message: 'Something went wrong'));
  }

  /// auto handle error with null/ignore data
  Future<Either<ErrorResponse?, void>> requestIgnoreData<T>({
    required ApiRouteConfigurable route,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};

    try {
      final response = await instance.fetch<Map<String, dynamic>>(config);
      final responseData = response.data;

      if (response.statusCode == 200) {
        final res = ResponseWrapper<ApiResponse<T>>.init(
          create: () => ApiResponse<T>(decodeData: (_) => null),
          json: responseData,
        );
        final response = res.response;

        if (response.status == ApiResponse.statusFail &&
            response.message != null) {
          return Left(ErrorResponse(
            message: response.message,
            dataFail: response.dataFail,
          ));
        }

        return const Right(null);
      }
    } on DioError catch (err) {
      if (err.type == DioErrorType.connectTimeout) {
        return Left(handleLeftError(
          err: err,
          reason: "Timeout. path: ${config.path}",
          errorCode: 'TIMEOUT',
        ));
      }

      return Left(handleLeftError(
        err: err,
        reason: "DioError. path: ${config.path}",
        errorCode: err.response?.statusCode.toString() ?? '00',
      ));
    } on TypeError catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "TypeError. path: ${config.path}",
        errorCode: 'TYPE',
      ));
    } on SocketException catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "SocketException. path: ${config.path}",
        errorCode: 'SOCKET',
      ));
    } on Exception catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "Exception. path: ${config.path}",
        errorCode: 'GENERAL',
      ));
    }

    return Left(ErrorResponse(message: 'Something went wrong'));
  }

  // request list data with error handling
  Future<Either<ErrorResponse?, List<T>>> requestList<T>({
    required ApiRouteConfigurable route,
    required DecodeData<T> decodeData,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};

    try {
      final response = await instance.fetch<Map<String, dynamic>>(config);
      final responseData = response.data;

      if (response.statusCode == 200) {
        final res = ResponseWrapper<ApiListResponse<T>>.init(
          create: () =>
              ApiListResponse<T>(decodeData: (data) => decodeData(data)),
          json: responseData,
        );
        final response = res.response;

        if (response.status == ApiResponse.statusFail &&
            response.message != null) {
          return Left(ErrorResponse(
            message: response.message,
            dataFail: response.dataFail,
          ));
        }

        // only null if error
        return Right(response.data ?? []);
      }
    } on DioError catch (err) {
      if (err.type == DioErrorType.connectTimeout) {
        return Left(handleLeftError(
          err: err,
          reason: "Timeout. path: ${config.path}",
          errorCode: 'TIMEOUT',
        ));
      }

      return Left(handleLeftError(
        err: err,
        reason: "DioError. path: ${config.path}",
        errorCode: err.response?.statusCode.toString() ?? '00',
      ));
    } on TypeError catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "TypeError. path: ${config.path}",
        errorCode: 'TYPE',
      ));
    } on SocketException catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "SocketException. path: ${config.path}",
        errorCode: 'SOCKET',
      ));
    } on Exception catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "Exception. path: ${config.path}",
        errorCode: 'GENERAL',
      ));
    }

    return Left(ErrorResponse(message: 'Something went wrong'));
  }

  // request lazy load list with error handling
  Future<Either<ErrorResponse?, List<T>>> requestRecords<T>({
    required ApiRouteConfigurable route,
    required DecodeData<T> decodeData,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};

    try {
      final response = await instance.fetch<Map<String, dynamic>>(config);
      final responseData = response.data;

      if (response.statusCode == 200) {
        final res = ResponseWrapper<ApiRecordsResponse<T>>.init(
          create: () => ApiRecordsResponse<T>(
            decodeData: (data) => decodeData(data),
          ),
          json: responseData,
        );
        final response = res.response;

        if (response.status == ApiResponse.statusFail &&
            response.message != null) {
          return Left(ErrorResponse(
            message: response.message,
            dataFail: response.dataFail,
          ));
        }

        // only null if error
        return Right(response.records);
      }
    } on DioError catch (err) {
      if (err.type == DioErrorType.connectTimeout) {
        return Left(handleLeftError(
          err: err,
          reason: "Timeout. path: ${config.path}",
          errorCode: 'TIMEOUT',
        ));
      }

      return Left(handleLeftError(
        err: err,
        reason: "DioError. path: ${config.path}",
        errorCode: err.response?.statusCode.toString() ??
            err.type.toString().toUpperCase(),
      ));
    } on TypeError catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "TypeError. path: ${config.path}",
        errorCode: 'TYPE',
      ));
    } on SocketException catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "SocketException. path: ${config.path}",
        errorCode: 'SOCKET',
      ));
    } on Exception catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "Exception. path: ${config.path}",
        errorCode: 'GENERAL',
      ));
    }

    return Left(ErrorResponse(message: 'Something went wrong'));
  }

  // request lazy load list with error handling with metadata
  Future<Either<ErrorResponse?, ApiRecordsResponse<T>>>
      requestRecordsWithMeta<T>({
    required ApiRouteConfigurable route,
    required DecodeData<T> decodeData,
    String? contentType = Headers.jsonContentType,
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    final config = route.getConfig();
    config.baseUrl = options.baseUrl;
    config.headers[Headers.acceptHeader] = Headers.jsonContentType;
    config.contentType = contentType;
    config.data = data;
    config.queryParameters = queryParams ?? {};

    try {
      final response = await instance.fetch<Map<String, dynamic>>(config);
      final responseData = response.data;

      if (response.statusCode == 200) {
        final res = ResponseWrapper<ApiRecordsResponse<T>>.init(
          create: () => ApiRecordsResponse<T>(
            decodeData: (data) => decodeData(data),
          ),
          json: responseData,
        );
        final response = res.response;

        if (response.status == ApiResponse.statusFail &&
            response.message != null) {
          return Left(ErrorResponse(
            message: response.message,
            dataFail: response.dataFail,
          ));
        }

        // only null if error
        return Right(response);
      }
    } on DioError catch (err) {
      if (err.type == DioErrorType.connectTimeout) {
        return Left(handleLeftError(
          err: err,
          reason: "Timeout. path: ${config.path}",
          errorCode: 'TIMEOUT',
        ));
      }

      return Left(handleLeftError(
        err: err,
        reason: "DioError. path: ${config.path}",
        errorCode: err.response?.statusCode.toString() ??
            err.type.toString().toUpperCase(),
      ));
    } on TypeError catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "TypeError. path: ${config.path}",
        errorCode: 'TYPE',
      ));
    } on SocketException catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "SocketException. path: ${config.path}",
        errorCode: 'SOCKET',
      ));
    } on Exception catch (err) {
      return Left(handleLeftError(
        err: err,
        reason: "Exception. path: ${config.path}",
        errorCode: 'GENERAL',
      ));
    }

    return Left(ErrorResponse(message: 'Something went wrong'));
  }

  static ErrorResponse? handleLeftError({
    required dynamic err,
    required String reason,
    required String errorCode,
  }) {
    if (kReleaseMode) {
      FirebaseCrashlytics.instance.recordError(
        err,
        err?.stackTrace,
        reason: reason,
      );
    }

    if (!Get.isSnackbarOpen) {
      errorSnackbar('${'error.backend'.tr} [$errorCode]');
    }

    Utils.dPrint(reason);
    Utils.dPrint(err?.stackTrace.toString());

    return null;
  }
}
