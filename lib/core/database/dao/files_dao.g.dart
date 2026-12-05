// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'files_dao.dart';

// ignore_for_file: type=lint
mixin _$FilesDaoMixin on DatabaseAccessor<AppDatabase> {
  $VaultsTable get vaults => attachedDatabase.vaults;
  $FilesTable get files => attachedDatabase.files;
  $TrashTable get trash => attachedDatabase.trash;
  FilesDaoManager get managers => FilesDaoManager(this);
}

class FilesDaoManager {
  final _$FilesDaoMixin _db;
  FilesDaoManager(this._db);
  $$VaultsTableTableManager get vaults =>
      $$VaultsTableTableManager(_db.attachedDatabase, _db.vaults);
  $$FilesTableTableManager get files =>
      $$FilesTableTableManager(_db.attachedDatabase, _db.files);
  $$TrashTableTableManager get trash =>
      $$TrashTableTableManager(_db.attachedDatabase, _db.trash);
}
