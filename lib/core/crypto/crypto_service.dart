import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';

/// Service responsible for all cryptographic operations.
class CryptoService {
  final AesGcm _aesGcm = AesGcm.with256bits();
  
  // Argon2id parameters optimized for security and mobile performance.
  // Note: In a production app, these should be tuned appropriately.
  final int _iterations = 3;
  final int _memory = 65536; // 64 MB
  final int _parallelism = 2;

  /// Generates a random salt (usually 16 bytes for Argon2).
  Future<List<int>> generateSalt({int length = 16}) async {
    final random = math.Random.secure();
    return List<int>.generate(length, (_) => random.nextInt(256));
  }

  /// Generates a random cryptographic key (e.g., Master Key or File Encryption Key).
  Future<SecretKey> generateRandomKey() async {
    return await _aesGcm.newSecretKey();
  }

  /// Derives a Key Encryption Key (KEK) from a user password and a salt using Argon2id.
  Future<SecretKey> deriveKeyFromPassword({
    required String password,
    required List<int> salt,
  }) async {
    final argon2 = Argon2id(
      iterations: _iterations,
      memory: _memory,
      parallelism: _parallelism,
      hashLength: 32, // 256 bits for AES-256
    );

    final secretKey = await argon2.deriveKeyFromPassword(
      password: password,
      nonce: salt,
    );

    // Convert Argon2id SecretKey to AES SecretKey
    final keyBytes = await secretKey.extractBytes();
    return SecretKey(keyBytes);
  }

  /// Encrypts data using AES-256-GCM.
  /// Returns a combined list of bytes: [nonce (12 bytes)] + [ciphertext] + [mac (16 bytes)]
  Future<List<int>> encryptData(List<int> data, SecretKey key) async {
    final secretBox = await _aesGcm.encrypt(
      data,
      secretKey: key,
    );

    final result = <int>[];
    result.addAll(secretBox.nonce);
    result.addAll(secretBox.cipherText);
    result.addAll(secretBox.mac.bytes);

    return result;
  }

  /// Decrypts data using AES-256-GCM.
  /// Expects the encrypted data format: [nonce (12 bytes)] + [ciphertext] + [mac (16 bytes)]
  Future<List<int>> decryptData(List<int> encryptedData, SecretKey key) async {
    if (encryptedData.length < 28) {
      throw Exception('Invalid encrypted data format or corrupted file.');
    }

    final nonce = encryptedData.sublist(0, 12);
    final macBytes = encryptedData.sublist(encryptedData.length - 16);
    final cipherText = encryptedData.sublist(12, encryptedData.length - 16);

    final secretBox = SecretBox(
      cipherText,
      nonce: nonce,
      mac: Mac(macBytes),
    );

    return await _aesGcm.decrypt(
      secretBox,
      secretKey: key,
    );
  }

  /// Helper to convert a string to a SecretKey (used for storing/retrieving keys as Base64)
  Future<SecretKey> keyFromBase64(String base64Key) async {
    return SecretKey(base64Decode(base64Key));
  }

  /// Helper to convert a SecretKey to Base64 string
  Future<String> keyToBase64(SecretKey key) async {
    final bytes = await key.extractBytes();
    return base64Encode(bytes);
  }
}
