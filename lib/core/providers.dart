import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'crypto/crypto_service.dart';
import 'security/secure_storage_service.dart';
import 'security/key_management_service.dart';
import 'storage/file_storage_service.dart';
import 'storage/secure_cache_manager.dart';
import 'database/database.dart';

// Global Providers for Core Services

final cryptoServiceProvider = Provider<CryptoService>((ref) {
  return CryptoService();
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final keyManagementServiceProvider = Provider<KeyManagementService>((ref) {
  final crypto = ref.watch(cryptoServiceProvider);
  final secureStorage = ref.watch(secureStorageServiceProvider);
  return KeyManagementService(crypto, secureStorage);
});

final fileStorageServiceProvider = Provider<FileStorageService>((ref) {
  final crypto = ref.watch(cryptoServiceProvider);
  return FileStorageService(crypto);
});

final secureCacheManagerProvider = Provider<SecureCacheManager>((ref) {
  final crypto = ref.watch(cryptoServiceProvider);
  return SecureCacheManager(crypto);
});

final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});
