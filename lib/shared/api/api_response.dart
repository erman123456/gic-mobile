import 'dart:convert';

import 'decodable.dart';

///A function that creates an object of type [T]
typedef Create<T> = T Function();

///Construct to get object from generic class
abstract class GenericObject<T> {
  Create<Decodable?>? create;

  GenericObject({required this.create});

  T genericObject(dynamic data) {
    final item = create?.call();
    return item?.decode(data) as T;
  }
}

// for decode map data
// function can be null
typedef DecodeData<T> = T Function(Map<String, dynamic>);

///Construct to wrap response from API.
///
///Used it as return object of APIController to handle any kind of response.
class ResponseWrapper<T> extends GenericObject<T> {
  late T response;
  ErrorResponse? error;

  ResponseWrapper({
    required Create<Decodable> create,
    this.error,
  }) : super(create: create);

  factory ResponseWrapper.init({
    required Create<Decodable> create,
    Map<String, dynamic>? json,
  }) {
    final wrapper = ResponseWrapper<T>(create: create);
    wrapper.response = wrapper.genericObject(json);
    return wrapper;
  }
}

class ErrorResponse implements Exception {
  String? message;
  String? dataFail;

  ErrorResponse({required this.message, this.dataFail});

  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    return ErrorResponse(
      message: json['message'] as String?,
      dataFail: json['data_fail'] as String?,
    );
  }

  @override
  String toString() {
    return message ?? '';
  }
}

class ApiResponse<T> implements Decodable<ApiResponse<T>> {
  late String status;
  late String? message;
  late T? data;
  late String? dataFail;
  final DecodeData<T?>? decodeData;

  static const statusSuccess = 'success';
  static const statusFail = 'fail';
  static const statusError = 'error';

  ApiResponse({required this.decodeData});

  @override
  ApiResponse<T> decode(dynamic json) {
    status = json['status'] as String;
    message = json['message'] as String?;

    final jsonFail = json['data_fail'];
    if (jsonFail != null) {
      if (jsonFail is Map<String, dynamic>) {
        dataFail = jsonEncode(jsonFail);
      } else {
        dataFail = jsonFail?.toString();
      }
    }

    final jsonData = json['data'];
    if (jsonData is Map<String, dynamic>) {
      data = decodeData?.call(jsonData);
    } else if (jsonData is T) {
      data = jsonData;
    } else {
      data = null;
    }
    return this;
  }
}

/// Ini untuk kasus data = [ {'k': 'v'}, {'k2': 'v2'}, ... ]
/// Klo list data = [ 'string 1, 'string 2', ... ] decode data null-kan aja. ApiListResponse<String>
class ApiListResponse<T> implements Decodable<ApiListResponse<T>> {
  late String status;
  late String? message;
  late List<T>? data;
  late String? dataFail;
  final DecodeData<T> decodeData;

  static const statusSuccess = 'success';
  static const statusFail = 'fail';
  static const statusError = 'error';

  ApiListResponse({required this.decodeData});

  @override
  ApiListResponse<T> decode(dynamic json) {
    status = json['status'] as String;
    message = json['message'] as String?;
    // dataFail = json['data_fail'] as String?;

    final jsonFail = json['data_fail'];
    if (jsonFail != null) {
      if (jsonFail is Map<String, dynamic>) {
        dataFail = jsonEncode(jsonFail);
      } else {
        dataFail = jsonFail?.toString();
      }
    }

    data = [];
    final jsonData = json['data'];
    if (jsonData != null) {
      jsonData.forEach((item) {
        if (item is Map<String, dynamic>) {
          data?.add(decodeData(item));
        } else {
          data?.add(item as T);
        }
      });
    }

    return this;
  }
}

/// Sama kayak list, tapi untuk format lazy load
class ApiRecordsResponse<T> implements Decodable<ApiRecordsResponse<T>> {
  late String status;
  late String? message;
  late ApiRecordsMetadata? metadata;
  late List<T> records;
  late String? dataFail;
  final DecodeData<T> decodeData;

  static const statusSuccess = 'success';
  static const statusFail = 'fail';
  static const statusError = 'error';

  ApiRecordsResponse({required this.decodeData});

  @override
  ApiRecordsResponse<T> decode(dynamic json) {
    status = json['status'] as String;
    message = json['message'] as String?;
    records = [];

    final jsonFail = json['data_fail'];
    if (jsonFail != null) {
      if (jsonFail is Map<String, dynamic>) {
        dataFail = jsonEncode(jsonFail);
      } else {
        dataFail = jsonFail?.toString();
      }
    }

    if (json['data'] != null) {
      metadata = ApiRecordsMetadata(
        page: json['data']['_metadata']['page'].toString(),
        perPage: json['data']['_metadata']['per_page'].toString(),
        total: json['data']['_metadata']['total'] ?? 0,
      );
      json['data']['records'].forEach((item) {
        if (item is Map<String, dynamic>) {
          records.add(decodeData(item));
        } else {
          records.add(item as T);
        }
      });
    }

    return this;
  }
}

class ApiRecordsMetadata {
  final String? page;
  final String? perPage;
  final int? total;

  ApiRecordsMetadata({
    this.page,
    this.perPage,
    this.total,
  });
}
