import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dao/files_dao.dart';
import 'dao/trash_dao.dart';

part 'database.g.dart';

@DataClassName('VaultEntry')
class Vaults extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get autoLockMinutes => integer().withDefault(const Constant(5))();
  BoolColumn get enableFingerprint => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FileEntry')
class Files extends Table {
  TextColumn get id => text()();
  TextColumn get vaultId => text().references(Vaults, #id)();
  TextColumn get internalName => text()();
  TextColumn get displayName => text()();
  IntColumn get sizeBytes => integer()();
  TextColumn get mimeType => text()();
  DateTimeColumn get dateAdded => dateTime()();
  // The File Encryption Key (FEK), encrypted by the Master Key (MK), stored as Base64
  TextColumn get encryptedFek => text()();
  TextColumn get folderId => text().nullable()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FolderEntry')
class Folders extends Table {
  TextColumn get id => text()();
  TextColumn get vaultId => text().references(Vaults, #id)();
  TextColumn get name => text()();
  TextColumn get parentId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TrashEntry')
class Trash extends Table {
  TextColumn get id => text()();
  TextColumn get fileId => text().references(Files, #id)();
  DateTimeColumn get deletedAt => dateTime()();
  DateTimeColumn get scheduledForPermanentDeletion => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [Vaults, Files, Folders, Trash],
  daos: [FilesDao, TrashDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'vault_data', 'database', 'vault_db.sqlite'));
    if (!await file.parent.exists()) {
      await file.parent.create(recursive: true);
    }
    return NativeDatabase.createInBackground(file);
  });
}
