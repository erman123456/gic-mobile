import 'package:alice/alice.dart';

import 'utils.dart';

class AliceUtils {
  AliceUtils._privateConstructor();

  static final AliceUtils instance = AliceUtils._privateConstructor();

  Alice? alice;

  void setup() {
    Utils.dPrint('start alice');
    alice = Alice(
      darkTheme: false,
      showInspectorOnShake: true,
      notificationIcon: 'ic_notification_default',
      showShareButton: false,
      showNotification: false,
    );
  }
}
