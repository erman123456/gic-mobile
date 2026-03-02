import 'package:dio/dio.dart';

// ignore: one_member_abstracts
abstract class ApiRouteConfigurable {
  RequestOptions getConfig();
}

class ApiMethod {
  static const get = 'GET';
  static const post = 'POST';
  static const put = 'PUT';
  static const patch = 'PATCH';
  static const delete = 'DELETE';
}

// pass extra value to detect public or auth api
const noAuth = {'no_auth': true};
