import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service responsible for securely storing small sensitive data (like the Master Key).
class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService()
      : _storage = const FlutterSecureStorage(
          aOptions: AndroidOptions(
            encryptedSharedPreferences: true,
          ),
          iOptions: IOSOptions(
            accessibility: KeychainAccessibility.first_unlock,
          ),
        );

  /// Saves a key-value pair securely.
  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// Reads a value securely.
  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  /// Deletes a specific key.
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  /// Clears all stored data (Useful for completely resetting the vault).
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}
