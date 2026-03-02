import 'package:encrypt/encrypt.dart';

class CryptoUtils {
  final Key _key;
  final IV _iv;

  CryptoUtils({
    required String key,
    int ivLength = 16,
  })  : _key = Key.fromUtf8(key),
        _iv = IV.fromLength(ivLength);

  Encrypted encrypt({required String plainText}) {
    return Encrypter(AES(_key)).encrypt(plainText, iv: _iv);
  }

  String decrypt({required Encrypted encrypted}) {
    return Encrypter(AES(_key)).decrypt(encrypted, iv: _iv);
  }

  /// This one can throw [FormatException]. Please use [try catch].
  String decryptFromBase64({required String encryptedBase64}) {
    return Encrypter(AES(_key)).decrypt64(encryptedBase64, iv: _iv);
  }
}
