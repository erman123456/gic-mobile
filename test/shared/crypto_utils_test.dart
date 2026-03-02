// ignore_for_file: avoid_print

import 'package:flutter_test/flutter_test.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/crypto_utils.dart';

void main() {
  test('test encrypt', () {
    final crypto = CryptoUtils(key: AppConfigs.uniLinksPrivateKey32);
    const plain = 'value nya dipanjangin cobak jadi panjang banget gak';

    final encrypted = crypto.encrypt(plainText: plain);
    print('encrypted: ${encrypted.base64}');

    final decrypted = crypto.decrypt(encrypted: encrypted);
    print('decrypted: $decrypted');
    expect(plain, decrypted);

    final decryptedBase64 =
        crypto.decryptFromBase64(encryptedBase64: encrypted.base64);
    expect(plain, decryptedBase64);

    try {
      final wrongBase64 = crypto.decryptFromBase64(
          encryptedBase64: '${encrypted.base64}Alkjasdfo=');

      expect(plain, isNot(wrongBase64));
    } on FormatException catch (e) {
      print(e);
    }
  });
}
