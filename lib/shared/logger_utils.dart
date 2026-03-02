// ignore: avoid_classes_with_only_static_members
class Logger {
  // Sample of abstract logging function
  static void write(String text, {bool isError = false}) {
    // ignore: avoid_print
    Future.microtask(() => print('** $text. isError: [$isError]'));
  }
}
