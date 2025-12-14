import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static const String keyToken = 'auth_token';
  static const String keyPremium = 'is_premium';

  // WRITE
  static Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  // READ
  static Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  // DELETE
  static Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  // CLEAR ALL (optional)
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
