import 'package:gic_mobile/constants/constants.dart';
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';

extension DoubleExtension on double {
  String toPriceFormat({
    bool useTwoDigit = false,
    bool noDecimal = false,
  }) {
    final pattern = noDecimal
        ? "#,##0"
        : useTwoDigit
            ? "#,##0.00"
            : "#,##0.00######";
    return NumberFormat(pattern, "en_US").format(this);
  }
}

extension NumExtension on num {
  String toPriceFormat({
    bool useTwoDigit = false,
    bool noDecimal = false,
  }) {
    final pattern = noDecimal
        ? "#,##0"
        : useTwoDigit
            ? "#,##0.00"
            : "#,##0.00######";
    return NumberFormat(pattern, "en_US").format(this);
  }
}

extension DateTimeExtension on DateTime {
  String toDefaultFormat() {
    return Jiffy(this).format(AppConfigs.defaultDateFormat);
  }

  /// Date format [reference](https://pub.dev/documentation/intl/latest/intl/DateFormat-class.html)
  String toFormat(String format) {
    return Jiffy(this).format(format);
  }

  Jiffy toJiffy() {
    return Jiffy(this);
  }
}

extension StringExtension on String {
  /// to check if string is start with negative (negative number)
  bool isNegative() {
    return this[0] == '-';
  }
}
