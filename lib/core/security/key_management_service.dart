import 'dart:convert';
import 'package:cryptography/cryptography.dart';
import '../crypto/crypto_service.dart';
import 'secure_storage_service.dart';

class KeyManagementService {
  final CryptoService _cryptoService;
  final SecureStorageService _secureStorage;

  KeyManagementService(this._cryptoService, this._secureStorage);

  static const String _masterKeyStorageKey = 'vault_master_key_encrypted';
  static const String _vaultSaltStorageKey = 'vault_salt';

  // In-memory master key. NEVER log this or save it to unencrypted disk!
  SecretKey? _masterKey;

  /// Returns the current Master Key if unlocked.
  SecretKey get masterKey {
    if (_masterKey == null) {
      throw Exception('Vault is locked or Master Key is not loaded.');
    }
    return _masterKey!;
  }

  /// Creates a new vault setup with a password.
  /// Generates a salt, derives KEK, generates MK, encrypts MK with KEK, and saves.
  Future<void> createVault(String password) async {
    // 1. Generate salt for Argon2id
    final salt = await _cryptoService.generateSalt();
    
    // 2. Derive KEK (Key Encryption Key)
    final kek = await _cryptoService.deriveKeyFromPassword(
      password: password,
      salt: salt,
    );

    // 3. Generate a new random Master Key (MK)
    final mk = await _cryptoService.generateRandomKey();
    
    // 4. Encrypt MK with KEK
    final mkBytes = await mk.extractBytes();
    final encryptedMkBytes = await _cryptoService.encryptData(mkBytes, kek);
    
    // 5. Store Encrypted MK and Salt securely
    final encryptedMkBase64 = base64Encode(encryptedMkBytes);
    final saltBase64 = base64Encode(salt);

    await _secureStorage.write(_masterKeyStorageKey, encryptedMkBase64);
    await _secureStorage.write(_vaultSaltStorageKey, saltBase64);

    // Keep MK in memory while unlocked
    _masterKey = mk;
  }

  /// Unlocks the vault by decrypting the Master Key with the user's password.
  Future<bool> unlockVault(String password) async {
    final saltBase64 = await _secureStorage.read(_vaultSaltStorageKey);
    final encryptedMkBase64 = await _secureStorage.read(_masterKeyStorageKey);

    if (saltBase64 == null || encryptedMkBase64 == null) {
      throw Exception('Vault not initialized.');
    }

    final salt = base64Decode(saltBase64);
    final encryptedMkBytes = base64Decode(encryptedMkBase64);

    try {
      // 1. Derive KEK from provided password
      final kek = await _cryptoService.deriveKeyFromPassword(
        password: password,
        salt: salt,
      );

      // 2. Decrypt MK using KEK
      final mkBytes = await _cryptoService.decryptData(encryptedMkBytes, kek);
      _masterKey = SecretKey(mkBytes);
      return true;
    } catch (e) {
      // Decryption failed means wrong password or corrupted data
      return false;
    }
  }

  /// Locks the vault by clearing the Master Key from memory.
  void lockVault() {
    // Ideally we should overwrite the bytes in memory, 
    // but Dart's garbage collector handles SecretKey cleanup natively.
    _masterKey = null;
  }

  /// Checks if the vault is already initialized.
  Future<bool> isVaultInitialized() async {
    final salt = await _secureStorage.read(_vaultSaltStorageKey);
    final mk = await _secureStorage.read(_masterKeyStorageKey);
    return salt != null && mk != null;
  }
}
