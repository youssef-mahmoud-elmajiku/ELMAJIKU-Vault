import 'dart:io';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:path/path.dart' as p;
import 'package:drift/drift.dart' as drift;

import '../../core/providers.dart';
import '../../core/database/database.dart';

final filesProvider = StateNotifierProvider<FilesNotifier, AsyncValue<List<FileEntry>>>((ref) {
  return FilesNotifier(ref);
});

class FilesNotifier extends StateNotifier<AsyncValue<List<FileEntry>>> {
  final Ref _ref;
  final _uuid = const Uuid();

  FilesNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadFiles();
  }

  Future<void> loadFiles() async {
    try {
      state = const AsyncValue.loading();
      final db = _ref.read(databaseProvider);
      
      final files = await db.filesDao.getActiveFiles();
      state = AsyncValue.data(files);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> searchFiles(String keyword) async {
    try {
      state = const AsyncValue.loading();
      final db = _ref.read(databaseProvider);
      
      final files = await db.filesDao.searchFiles(keyword);
      state = AsyncValue.data(files);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> moveToTrash(String fileId) async {
    final db = _ref.read(databaseProvider);
    final trashId = _uuid.v4();
    final now = DateTime.now();
    
    await db.trashDao.moveToTrash(TrashCompanion.insert(
      id: trashId,
      fileId: fileId,
      deletedAt: now,
      scheduledForPermanentDeletion: now.add(const Duration(days: 30)),
    ));
    
    await loadFiles();
  }

  Future<void> toggleFavorite(String fileId, bool isFavorite) async {
    final db = _ref.read(databaseProvider);
    await db.filesDao.toggleFavorite(fileId, isFavorite);
    await loadFiles();
  }

  Future<void> importFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any,
      );

      if (result == null || result.files.isEmpty) return;

      final keyMgmt = _ref.read(keyManagementServiceProvider);
      final fileStorage = _ref.read(fileStorageServiceProvider);
      final crypto = _ref.read(cryptoServiceProvider);
      final db = _ref.read(databaseProvider);

      final masterKey = keyMgmt.masterKey;
      
      const vaultId = 'default_vault'; 

      // Create Vault entry if it doesn't exist (mocking initialization for now)
      final vaultExists = await (db.select(db.vaults)..where((t) => t.id.equals(vaultId))).getSingleOrNull();
      if (vaultExists == null) {
        await db.into(db.vaults).insert(VaultsCompanion.insert(
          id: vaultId,
          name: 'الخزنة الرئيسية',
        ));
      }

      for (final pickedFile in result.files) {
        if (pickedFile.path == null) continue;
        
        final sourceFile = File(pickedFile.path!);
        final internalName = _uuid.v4();
        
        // 1. Generate unique File Encryption Key (FEK)
        final fek = await crypto.generateRandomKey();
        
        // 2. Encrypt file in chunks and store
        await fileStorage.importAndEncryptFile(
          sourceFile: sourceFile,
          internalFileName: internalName,
          fileEncryptionKey: fek,
        );

        // 3. Encrypt the FEK with Master Key
        final fekBytes = await fek.extractBytes();
        final encryptedFekBytes = await crypto.encryptData(fekBytes, masterKey);
        final encryptedFekBase64 = base64Encode(encryptedFekBytes);

        // 4. Save metadata to DB
        await db.filesDao.insertFile(FilesCompanion.insert(
          id: internalName,
          vaultId: vaultId,
          internalName: internalName,
          displayName: pickedFile.name,
          sizeBytes: pickedFile.size,
          mimeType: _getMimeType(pickedFile.name),
          dateAdded: DateTime.now(),
          encryptedFek: encryptedFekBase64,
        ));
      }
      
      // Refresh list after import
      await loadFiles();
      
    } catch (e) {
      // Keep it safe, log internally, don't expose raw errors to UI.
      // In a real app, we'd emit an error event to the UI using a separate provider/channel.
      print('Secure Log: Import failed - $e');
    }
  }

  String _getMimeType(String fileName) {
    final ext = p.extension(fileName).toLowerCase();
    switch (ext) {
      case '.jpg':
      case '.jpeg':
      case '.png':
      case '.gif':
        return 'image';
      case '.mp4':
      case '.mkv':
      case '.mov':
        return 'video';
      case '.mp3':
      case '.wav':
      case '.m4a':
        return 'audio';
      case '.pdf':
      case '.doc':
      case '.docx':
      case '.txt':
        return 'document';
      default:
        return 'other';
    }
  }
}
