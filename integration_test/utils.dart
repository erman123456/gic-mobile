class Utils {
  static Future<void> delay({int seconds = 1}) =>
      Future.delayed(Duration(seconds: seconds));
}