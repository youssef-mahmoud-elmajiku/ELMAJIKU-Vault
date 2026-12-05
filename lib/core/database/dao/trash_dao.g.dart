// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trash_dao.dart';

// ignore_for_file: type=lint
mixin _$TrashDaoMixin on DatabaseAccessor<AppDatabase> {
  $VaultsTable get vaults => attachedDatabase.vaults;
  $FilesTable get files => attachedDatabase.files;
  $TrashTable get trash => attachedDatabase.trash;
  TrashDaoManager get managers => TrashDaoManager(this);
}

class TrashDaoManager {
  final _$TrashDaoMixin _db;
  TrashDaoManager(this._db);
  $$VaultsTableTableManager get vaults =>
      $$VaultsTableTableManager(_db.attachedDatabase, _db.vaults);
  $$FilesTableTableManager get files =>
      $$FilesTableTableManager(_db.attachedDatabase, _db.files);
  $$TrashTableTableManager get trash =>
      $$TrashTableTableManager(_db.attachedDatabase, _db.trash);
}
