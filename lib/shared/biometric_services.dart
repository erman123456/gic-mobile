import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_ios/local_auth_ios.dart';

class BiometricServices {
  static final LocalAuthentication auth = LocalAuthentication();
  static final isDeviceSupported = auth.isDeviceSupported();

  static const iOSAuthMessages = IOSAuthMessages(
    cancelButton: 'Use PIN',
    goToSettingsButton: 'settings',
    goToSettingsDescription: 'Please set up your Touch ID.',
    lockOut: 'Please re-enable your Touch ID',
  );

  static const androidAuthMessages = AndroidAuthMessages(
    cancelButton: 'Use PIN',
    goToSettingsButton: 'settings',
    goToSettingsDescription: 'Please set up your Touch ID.',
  );

  static Future<bool> authenticate() async {
    try {
      return await auth.authenticate(
        localizedReason: 'Scan your fingerprint to authenticate',
        authMessages: [iOSAuthMessages, androidAuthMessages],
      );
    } catch (e) {
      errorSnackbar(e.toString());
      return false;
    }
  }
}
