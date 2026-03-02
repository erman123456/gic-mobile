import 'dart:convert';

import 'package:intl/intl.dart';

// ignore: avoid_classes_with_only_static_members
class JsonUtils {
  static bool boolFromInt(int value) => value == 1;

  // it must be done
  // ignore: avoid_positional_boolean_parameters
  static int boolToInt(bool value) => value ? 1 : 0;

  static String dateTimeToDateString(DateTime dateTime) =>
      DateFormat('yyyy-MM-dd').format(dateTime);

  static DateTime dateStringToDateTime(String date) => DateTime.parse(date);

  static Map<String, dynamic>? stringToJson(String? value) {
    if (value == null) return null;

    return jsonDecode(value);
  }

  static String? jsonToString(Map<String, dynamic>? value) {
    if (value == null) return null;

    return jsonEncode(value);
  }
}
