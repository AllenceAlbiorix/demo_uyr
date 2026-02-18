import 'dart:convert';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/foundation.dart' hide Key;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PasswordEncrypt {
  static final String? _base64KeyString = dotenv.env['ENCRYPTION_KEY'];

  static Key get _key {
    if (_base64KeyString == null || _base64KeyString!.isEmpty) {
      throw Exception('ENCRYPTION_KEY not found in .env');
    }
    return Key.fromBase64(_base64KeyString!);
  }

  static final encrypter =
  Encrypter(AES(_key, mode: AESMode.cbc, padding: 'PKCS7'));

  static String encryptPassword(String password) {
    try {
      final iv = IV.fromSecureRandom(16);
      final encrypted = encrypter.encrypt(password, iv: iv);
      final combined = '${iv.base64}:${encrypted.base64}';
      debugPrint('Password encrypted successfully');
      return combined;
    } catch (e, s) {
      debugPrint('Error encrypting password: $e');
      debugPrint('$s');
      return password;
    }
  }

  static String decryptPassword(String encryptedPassword) {
    try {
      final parts = encryptedPassword.split(':');
      if (parts.length != 2) {
        debugPrint('Invalid encrypted format');
        return encryptedPassword;
      }

      final iv = IV.fromBase64(parts[0]);
      final encrypted = Encrypted.fromBase64(parts[1]);
      final decrypted = encrypter.decrypt(encrypted, iv: iv);

      debugPrint('Password decrypted successfully');
      return decrypted;
    } catch (e, s) {
      debugPrint('Error decrypting password: $e');
      debugPrint('$s');
      return encryptedPassword;
    }
  }
}