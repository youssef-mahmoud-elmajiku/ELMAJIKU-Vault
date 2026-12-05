import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:drift/drift.dart' as drift;

import '../../core/providers.dart';
import '../../core/database/database.dart';
import '../files/files_provider.dart';

final trashProvider = StateNotifierProvider<TrashNotifier, AsyncValue<List<FileEntry>>>((ref) {
  return TrashNotifier(ref);
});

class TrashNotifier extends StateNotifier<AsyncValue<List<FileEntry>>> {
  final Ref _ref;

  TrashNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadTrash();
  }

  Future<void> loadTrash() async {
    try {
      state = const AsyncValue.loading();
      final db = _ref.read(databaseProvider);
      
      final trashedFiles = await db.trashDao.getTrashedFiles();
      state = AsyncValue.data(trashedFiles);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> restoreFile(String fileId) async {
    final db = _ref.read(databaseProvider);
    await db.trashDao.restoreFile(fileId);
    
    // Refresh both Trash and main Files list
    await loadTrash();
    await _ref.read(filesProvider.notifier).loadFiles();
  }

  Future<void> permanentlyDelete(String fileId) async {
    final db = _ref.read(databaseProvider);
    final fileStorage = _ref.read(fileStorageServiceProvider);

    // 1. Get file details to find physical path
    // Assuming we can fetch it, for simplicity we just fetch it via standard query here or we could add a method in FilesDao
    final fileEntry = await (db.select(db.files)..where((t) => t.id.equals(fileId))).getSingleOrNull();
    if (fileEntry != null) {
      final vaultDir = await fileStorage.getVaultDirectory();
      final physicalFile = File(p.join(vaultDir.path, '${fileEntry.internalName}.enc'));
      
      // 2. Secure wipe physical file
      await fileStorage.secureDelete(physicalFile);

      // 3. Delete from DB
      await db.trashDao.deleteFromTrash(fileId);
      await db.filesDao.deleteFile(fileId);
      
      await loadTrash();
    }
  }
}
