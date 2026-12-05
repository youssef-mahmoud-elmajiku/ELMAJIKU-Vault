// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $VaultsTable extends Vaults with TableInfo<$VaultsTable, VaultEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VaultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _autoLockMinutesMeta =
      const VerificationMeta('autoLockMinutes');
  @override
  late final GeneratedColumn<int> autoLockMinutes = GeneratedColumn<int>(
      'auto_lock_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(5));
  static const VerificationMeta _enableFingerprintMeta =
      const VerificationMeta('enableFingerprint');
  @override
  late final GeneratedColumn<bool> enableFingerprint = GeneratedColumn<bool>(
      'enable_fingerprint', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("enable_fingerprint" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, autoLockMinutes, enableFingerprint];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vaults';
  @override
  VerificationContext validateIntegrity(Insertable<VaultEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('auto_lock_minutes')) {
      context.handle(
          _autoLockMinutesMeta,
          autoLockMinutes.isAcceptableOrUnknown(
              data['auto_lock_minutes']!, _autoLockMinutesMeta));
    }
    if (data.containsKey('enable_fingerprint')) {
      context.handle(
          _enableFingerprintMeta,
          enableFingerprint.isAcceptableOrUnknown(
              data['enable_fingerprint']!, _enableFingerprintMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VaultEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VaultEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      autoLockMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}auto_lock_minutes'])!,
      enableFingerprint: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}enable_fingerprint'])!,
    );
  }

  @override
  $VaultsTable createAlias(String alias) {
    return $VaultsTable(attachedDatabase, alias);
  }
}

class VaultEntry extends DataClass implements Insertable<VaultEntry> {
  final String id;
  final String name;
  final int autoLockMinutes;
  final bool enableFingerprint;
  const VaultEntry(
      {required this.id,
      required this.name,
      required this.autoLockMinutes,
      required this.enableFingerprint});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['auto_lock_minutes'] = Variable<int>(autoLockMinutes);
    map['enable_fingerprint'] = Variable<bool>(enableFingerprint);
    return map;
  }

  VaultsCompanion toCompanion(bool nullToAbsent) {
    return VaultsCompanion(
      id: Value(id),
      name: Value(name),
      autoLockMinutes: Value(autoLockMinutes),
      enableFingerprint: Value(enableFingerprint),
    );
  }

  factory VaultEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VaultEntry(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      autoLockMinutes: serializer.fromJson<int>(json['autoLockMinutes']),
      enableFingerprint: serializer.fromJson<bool>(json['enableFingerprint']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'autoLockMinutes': serializer.toJson<int>(autoLockMinutes),
      'enableFingerprint': serializer.toJson<bool>(enableFingerprint),
    };
  }

  VaultEntry copyWith(
          {String? id,
          String? name,
          int? autoLockMinutes,
          bool? enableFingerprint}) =>
      VaultEntry(
        id: id ?? this.id,
        name: name ?? this.name,
        autoLockMinutes: autoLockMinutes ?? this.autoLockMinutes,
        enableFingerprint: enableFingerprint ?? this.enableFingerprint,
      );
  VaultEntry copyWithCompanion(VaultsCompanion data) {
    return VaultEntry(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      autoLockMinutes: data.autoLockMinutes.present
          ? data.autoLockMinutes.value
          : this.autoLockMinutes,
      enableFingerprint: data.enableFingerprint.present
          ? data.enableFingerprint.value
          : this.enableFingerprint,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VaultEntry(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('autoLockMinutes: $autoLockMinutes, ')
          ..write('enableFingerprint: $enableFingerprint')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, autoLockMinutes, enableFingerprint);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VaultEntry &&
          other.id == this.id &&
          other.name == this.name &&
          other.autoLockMinutes == this.autoLockMinutes &&
          other.enableFingerprint == this.enableFingerprint);
}

class VaultsCompanion extends UpdateCompanion<VaultEntry> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> autoLockMinutes;
  final Value<bool> enableFingerprint;
  final Value<int> rowid;
  const VaultsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.autoLockMinutes = const Value.absent(),
    this.enableFingerprint = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VaultsCompanion.insert({
    required String id,
    required String name,
    this.autoLockMinutes = const Value.absent(),
    this.enableFingerprint = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<VaultEntry> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? autoLockMinutes,
    Expression<bool>? enableFingerprint,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (autoLockMinutes != null) 'auto_lock_minutes': autoLockMinutes,
      if (enableFingerprint != null) 'enable_fingerprint': enableFingerprint,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VaultsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? autoLockMinutes,
      Value<bool>? enableFingerprint,
      Value<int>? rowid}) {
    return VaultsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      autoLockMinutes: autoLockMinutes ?? this.autoLockMinutes,
      enableFingerprint: enableFingerprint ?? this.enableFingerprint,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (autoLockMinutes.present) {
      map['auto_lock_minutes'] = Variable<int>(autoLockMinutes.value);
    }
    if (enableFingerprint.present) {
      map['enable_fingerprint'] = Variable<bool>(enableFingerprint.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VaultsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('autoLockMinutes: $autoLockMinutes, ')
          ..write('enableFingerprint: $enableFingerprint, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FilesTable extends Files with TableInfo<$FilesTable, FileEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _vaultIdMeta =
      const VerificationMeta('vaultId');
  @override
  late final GeneratedColumn<String> vaultId = GeneratedColumn<String>(
      'vault_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES vaults (id)'));
  static const VerificationMeta _internalNameMeta =
      const VerificationMeta('internalName');
  @override
  late final GeneratedColumn<String> internalName = GeneratedColumn<String>(
      'internal_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sizeBytesMeta =
      const VerificationMeta('sizeBytes');
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
      'size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateAddedMeta =
      const VerificationMeta('dateAdded');
  @override
  late final GeneratedColumn<DateTime> dateAdded = GeneratedColumn<DateTime>(
      'date_added', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _encryptedFekMeta =
      const VerificationMeta('encryptedFek');
  @override
  late final GeneratedColumn<String> encryptedFek = GeneratedColumn<String>(
      'encrypted_fek', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _folderIdMeta =
      const VerificationMeta('folderId');
  @override
  late final GeneratedColumn<String> folderId = GeneratedColumn<String>(
      'folder_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isFavoriteMeta =
      const VerificationMeta('isFavorite');
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
      'is_favorite', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_favorite" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        vaultId,
        internalName,
        displayName,
        sizeBytes,
        mimeType,
        dateAdded,
        encryptedFek,
        folderId,
        isFavorite
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'files';
  @override
  VerificationContext validateIntegrity(Insertable<FileEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vault_id')) {
      context.handle(_vaultIdMeta,
          vaultId.isAcceptableOrUnknown(data['vault_id']!, _vaultIdMeta));
    } else if (isInserting) {
      context.missing(_vaultIdMeta);
    }
    if (data.containsKey('internal_name')) {
      context.handle(
          _internalNameMeta,
          internalName.isAcceptableOrUnknown(
              data['internal_name']!, _internalNameMeta));
    } else if (isInserting) {
      context.missing(_internalNameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(_sizeBytesMeta,
          sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta));
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('date_added')) {
      context.handle(_dateAddedMeta,
          dateAdded.isAcceptableOrUnknown(data['date_added']!, _dateAddedMeta));
    } else if (isInserting) {
      context.missing(_dateAddedMeta);
    }
    if (data.containsKey('encrypted_fek')) {
      context.handle(
          _encryptedFekMeta,
          encryptedFek.isAcceptableOrUnknown(
              data['encrypted_fek']!, _encryptedFekMeta));
    } else if (isInserting) {
      context.missing(_encryptedFekMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(_folderIdMeta,
          folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta));
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
          _isFavoriteMeta,
          isFavorite.isAcceptableOrUnknown(
              data['is_favorite']!, _isFavoriteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FileEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FileEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      vaultId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vault_id'])!,
      internalName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}internal_name'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      sizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}size_bytes'])!,
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type'])!,
      dateAdded: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_added'])!,
      encryptedFek: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}encrypted_fek'])!,
      folderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}folder_id']),
      isFavorite: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_favorite'])!,
    );
  }

  @override
  $FilesTable createAlias(String alias) {
    return $FilesTable(attachedDatabase, alias);
  }
}

class FileEntry extends DataClass implements Insertable<FileEntry> {
  final String id;
  final String vaultId;
  final String internalName;
  final String displayName;
  final int sizeBytes;
  final String mimeType;
  final DateTime dateAdded;
  final String encryptedFek;
  final String? folderId;
  final bool isFavorite;
  const FileEntry(
      {required this.id,
      required this.vaultId,
      required this.internalName,
      required this.displayName,
      required this.sizeBytes,
      required this.mimeType,
      required this.dateAdded,
      required this.encryptedFek,
      this.folderId,
      required this.isFavorite});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vault_id'] = Variable<String>(vaultId);
    map['internal_name'] = Variable<String>(internalName);
    map['display_name'] = Variable<String>(displayName);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['mime_type'] = Variable<String>(mimeType);
    map['date_added'] = Variable<DateTime>(dateAdded);
    map['encrypted_fek'] = Variable<String>(encryptedFek);
    if (!nullToAbsent || folderId != null) {
      map['folder_id'] = Variable<String>(folderId);
    }
    map['is_favorite'] = Variable<bool>(isFavorite);
    return map;
  }

  FilesCompanion toCompanion(bool nullToAbsent) {
    return FilesCompanion(
      id: Value(id),
      vaultId: Value(vaultId),
      internalName: Value(internalName),
      displayName: Value(displayName),
      sizeBytes: Value(sizeBytes),
      mimeType: Value(mimeType),
      dateAdded: Value(dateAdded),
      encryptedFek: Value(encryptedFek),
      folderId: folderId == null && nullToAbsent
          ? const Value.absent()
          : Value(folderId),
      isFavorite: Value(isFavorite),
    );
  }

  factory FileEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FileEntry(
      id: serializer.fromJson<String>(json['id']),
      vaultId: serializer.fromJson<String>(json['vaultId']),
      internalName: serializer.fromJson<String>(json['internalName']),
      displayName: serializer.fromJson<String>(json['displayName']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      dateAdded: serializer.fromJson<DateTime>(json['dateAdded']),
      encryptedFek: serializer.fromJson<String>(json['encryptedFek']),
      folderId: serializer.fromJson<String?>(json['folderId']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vaultId': serializer.toJson<String>(vaultId),
      'internalName': serializer.toJson<String>(internalName),
      'displayName': serializer.toJson<String>(displayName),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'mimeType': serializer.toJson<String>(mimeType),
      'dateAdded': serializer.toJson<DateTime>(dateAdded),
      'encryptedFek': serializer.toJson<String>(encryptedFek),
      'folderId': serializer.toJson<String?>(folderId),
      'isFavorite': serializer.toJson<bool>(isFavorite),
    };
  }

  FileEntry copyWith(
          {String? id,
          String? vaultId,
          String? internalName,
          String? displayName,
          int? sizeBytes,
          String? mimeType,
          DateTime? dateAdded,
          String? encryptedFek,
          Value<String?> folderId = const Value.absent(),
          bool? isFavorite}) =>
      FileEntry(
        id: id ?? this.id,
        vaultId: vaultId ?? this.vaultId,
        internalName: internalName ?? this.internalName,
        displayName: displayName ?? this.displayName,
        sizeBytes: sizeBytes ?? this.sizeBytes,
        mimeType: mimeType ?? this.mimeType,
        dateAdded: dateAdded ?? this.dateAdded,
        encryptedFek: encryptedFek ?? this.encryptedFek,
        folderId: folderId.present ? folderId.value : this.folderId,
        isFavorite: isFavorite ?? this.isFavorite,
      );
  FileEntry copyWithCompanion(FilesCompanion data) {
    return FileEntry(
      id: data.id.present ? data.id.value : this.id,
      vaultId: data.vaultId.present ? data.vaultId.value : this.vaultId,
      internalName: data.internalName.present
          ? data.internalName.value
          : this.internalName,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      dateAdded: data.dateAdded.present ? data.dateAdded.value : this.dateAdded,
      encryptedFek: data.encryptedFek.present
          ? data.encryptedFek.value
          : this.encryptedFek,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      isFavorite:
          data.isFavorite.present ? data.isFavorite.value : this.isFavorite,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FileEntry(')
          ..write('id: $id, ')
          ..write('vaultId: $vaultId, ')
          ..write('internalName: $internalName, ')
          ..write('displayName: $displayName, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('dateAdded: $dateAdded, ')
          ..write('encryptedFek: $encryptedFek, ')
          ..write('folderId: $folderId, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vaultId, internalName, displayName,
      sizeBytes, mimeType, dateAdded, encryptedFek, folderId, isFavorite);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileEntry &&
          other.id == this.id &&
          other.vaultId == this.vaultId &&
          other.internalName == this.internalName &&
          other.displayName == this.displayName &&
          other.sizeBytes == this.sizeBytes &&
          other.mimeType == this.mimeType &&
          other.dateAdded == this.dateAdded &&
          other.encryptedFek == this.encryptedFek &&
          other.folderId == this.folderId &&
          other.isFavorite == this.isFavorite);
}

class FilesCompanion extends UpdateCompanion<FileEntry> {
  final Value<String> id;
  final Value<String> vaultId;
  final Value<String> internalName;
  final Value<String> displayName;
  final Value<int> sizeBytes;
  final Value<String> mimeType;
  final Value<DateTime> dateAdded;
  final Value<String> encryptedFek;
  final Value<String?> folderId;
  final Value<bool> isFavorite;
  final Value<int> rowid;
  const FilesCompanion({
    this.id = const Value.absent(),
    this.vaultId = const Value.absent(),
    this.internalName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.dateAdded = const Value.absent(),
    this.encryptedFek = const Value.absent(),
    this.folderId = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FilesCompanion.insert({
    required String id,
    required String vaultId,
    required String internalName,
    required String displayName,
    required int sizeBytes,
    required String mimeType,
    required DateTime dateAdded,
    required String encryptedFek,
    this.folderId = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        vaultId = Value(vaultId),
        internalName = Value(internalName),
        displayName = Value(displayName),
        sizeBytes = Value(sizeBytes),
        mimeType = Value(mimeType),
        dateAdded = Value(dateAdded),
        encryptedFek = Value(encryptedFek);
  static Insertable<FileEntry> custom({
    Expression<String>? id,
    Expression<String>? vaultId,
    Expression<String>? internalName,
    Expression<String>? displayName,
    Expression<int>? sizeBytes,
    Expression<String>? mimeType,
    Expression<DateTime>? dateAdded,
    Expression<String>? encryptedFek,
    Expression<String>? folderId,
    Expression<bool>? isFavorite,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vaultId != null) 'vault_id': vaultId,
      if (internalName != null) 'internal_name': internalName,
      if (displayName != null) 'display_name': displayName,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (mimeType != null) 'mime_type': mimeType,
      if (dateAdded != null) 'date_added': dateAdded,
      if (encryptedFek != null) 'encrypted_fek': encryptedFek,
      if (folderId != null) 'folder_id': folderId,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? vaultId,
      Value<String>? internalName,
      Value<String>? displayName,
      Value<int>? sizeBytes,
      Value<String>? mimeType,
      Value<DateTime>? dateAdded,
      Value<String>? encryptedFek,
      Value<String?>? folderId,
      Value<bool>? isFavorite,
      Value<int>? rowid}) {
    return FilesCompanion(
      id: id ?? this.id,
      vaultId: vaultId ?? this.vaultId,
      internalName: internalName ?? this.internalName,
      displayName: displayName ?? this.displayName,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      mimeType: mimeType ?? this.mimeType,
      dateAdded: dateAdded ?? this.dateAdded,
      encryptedFek: encryptedFek ?? this.encryptedFek,
      folderId: folderId ?? this.folderId,
      isFavorite: isFavorite ?? this.isFavorite,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vaultId.present) {
      map['vault_id'] = Variable<String>(vaultId.value);
    }
    if (internalName.present) {
      map['internal_name'] = Variable<String>(internalName.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (dateAdded.present) {
      map['date_added'] = Variable<DateTime>(dateAdded.value);
    }
    if (encryptedFek.present) {
      map['encrypted_fek'] = Variable<String>(encryptedFek.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<String>(folderId.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FilesCompanion(')
          ..write('id: $id, ')
          ..write('vaultId: $vaultId, ')
          ..write('internalName: $internalName, ')
          ..write('displayName: $displayName, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('mimeType: $mimeType, ')
          ..write('dateAdded: $dateAdded, ')
          ..write('encryptedFek: $encryptedFek, ')
          ..write('folderId: $folderId, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoldersTable extends Folders with TableInfo<$FoldersTable, FolderEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoldersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _vaultIdMeta =
      const VerificationMeta('vaultId');
  @override
  late final GeneratedColumn<String> vaultId = GeneratedColumn<String>(
      'vault_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES vaults (id)'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _parentIdMeta =
      const VerificationMeta('parentId');
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
      'parent_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, vaultId, name, parentId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'folders';
  @override
  VerificationContext validateIntegrity(Insertable<FolderEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vault_id')) {
      context.handle(_vaultIdMeta,
          vaultId.isAcceptableOrUnknown(data['vault_id']!, _vaultIdMeta));
    } else if (isInserting) {
      context.missing(_vaultIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(_parentIdMeta,
          parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FolderEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FolderEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      vaultId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vault_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      parentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parent_id']),
    );
  }

  @override
  $FoldersTable createAlias(String alias) {
    return $FoldersTable(attachedDatabase, alias);
  }
}

class FolderEntry extends DataClass implements Insertable<FolderEntry> {
  final String id;
  final String vaultId;
  final String name;
  final String? parentId;
  const FolderEntry(
      {required this.id,
      required this.vaultId,
      required this.name,
      this.parentId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vault_id'] = Variable<String>(vaultId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    return map;
  }

  FoldersCompanion toCompanion(bool nullToAbsent) {
    return FoldersCompanion(
      id: Value(id),
      vaultId: Value(vaultId),
      name: Value(name),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
    );
  }

  factory FolderEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FolderEntry(
      id: serializer.fromJson<String>(json['id']),
      vaultId: serializer.fromJson<String>(json['vaultId']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<String?>(json['parentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vaultId': serializer.toJson<String>(vaultId),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<String?>(parentId),
    };
  }

  FolderEntry copyWith(
          {String? id,
          String? vaultId,
          String? name,
          Value<String?> parentId = const Value.absent()}) =>
      FolderEntry(
        id: id ?? this.id,
        vaultId: vaultId ?? this.vaultId,
        name: name ?? this.name,
        parentId: parentId.present ? parentId.value : this.parentId,
      );
  FolderEntry copyWithCompanion(FoldersCompanion data) {
    return FolderEntry(
      id: data.id.present ? data.id.value : this.id,
      vaultId: data.vaultId.present ? data.vaultId.value : this.vaultId,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FolderEntry(')
          ..write('id: $id, ')
          ..write('vaultId: $vaultId, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vaultId, name, parentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FolderEntry &&
          other.id == this.id &&
          other.vaultId == this.vaultId &&
          other.name == this.name &&
          other.parentId == this.parentId);
}

class FoldersCompanion extends UpdateCompanion<FolderEntry> {
  final Value<String> id;
  final Value<String> vaultId;
  final Value<String> name;
  final Value<String?> parentId;
  final Value<int> rowid;
  const FoldersCompanion({
    this.id = const Value.absent(),
    this.vaultId = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoldersCompanion.insert({
    required String id,
    required String vaultId,
    required String name,
    this.parentId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        vaultId = Value(vaultId),
        name = Value(name);
  static Insertable<FolderEntry> custom({
    Expression<String>? id,
    Expression<String>? vaultId,
    Expression<String>? name,
    Expression<String>? parentId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vaultId != null) 'vault_id': vaultId,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoldersCompanion copyWith(
      {Value<String>? id,
      Value<String>? vaultId,
      Value<String>? name,
      Value<String?>? parentId,
      Value<int>? rowid}) {
    return FoldersCompanion(
      id: id ?? this.id,
      vaultId: vaultId ?? this.vaultId,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vaultId.present) {
      map['vault_id'] = Variable<String>(vaultId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoldersCompanion(')
          ..write('id: $id, ')
          ..write('vaultId: $vaultId, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrashTable extends Trash with TableInfo<$TrashTable, TrashEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrashTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileIdMeta = const VerificationMeta('fileId');
  @override
  late final GeneratedColumn<String> fileId = GeneratedColumn<String>(
      'file_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES files (id)'));
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _scheduledForPermanentDeletionMeta =
      const VerificationMeta('scheduledForPermanentDeletion');
  @override
  late final GeneratedColumn<DateTime> scheduledForPermanentDeletion =
      GeneratedColumn<DateTime>(
          'scheduled_for_permanent_deletion', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, fileId, deletedAt, scheduledForPermanentDeletion];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trash';
  @override
  VerificationContext validateIntegrity(Insertable<TrashEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('file_id')) {
      context.handle(_fileIdMeta,
          fileId.isAcceptableOrUnknown(data['file_id']!, _fileIdMeta));
    } else if (isInserting) {
      context.missing(_fileIdMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    } else if (isInserting) {
      context.missing(_deletedAtMeta);
    }
    if (data.containsKey('scheduled_for_permanent_deletion')) {
      context.handle(
          _scheduledForPermanentDeletionMeta,
          scheduledForPermanentDeletion.isAcceptableOrUnknown(
              data['scheduled_for_permanent_deletion']!,
              _scheduledForPermanentDeletionMeta));
    } else if (isInserting) {
      context.missing(_scheduledForPermanentDeletionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrashEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrashEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      fileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_id'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at'])!,
      scheduledForPermanentDeletion: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}scheduled_for_permanent_deletion'])!,
    );
  }

  @override
  $TrashTable createAlias(String alias) {
    return $TrashTable(attachedDatabase, alias);
  }
}

class TrashEntry extends DataClass implements Insertable<TrashEntry> {
  final String id;
  final String fileId;
  final DateTime deletedAt;
  final DateTime scheduledForPermanentDeletion;
  const TrashEntry(
      {required this.id,
      required this.fileId,
      required this.deletedAt,
      required this.scheduledForPermanentDeletion});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['file_id'] = Variable<String>(fileId);
    map['deleted_at'] = Variable<DateTime>(deletedAt);
    map['scheduled_for_permanent_deletion'] =
        Variable<DateTime>(scheduledForPermanentDeletion);
    return map;
  }

  TrashCompanion toCompanion(bool nullToAbsent) {
    return TrashCompanion(
      id: Value(id),
      fileId: Value(fileId),
      deletedAt: Value(deletedAt),
      scheduledForPermanentDeletion: Value(scheduledForPermanentDeletion),
    );
  }

  factory TrashEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrashEntry(
      id: serializer.fromJson<String>(json['id']),
      fileId: serializer.fromJson<String>(json['fileId']),
      deletedAt: serializer.fromJson<DateTime>(json['deletedAt']),
      scheduledForPermanentDeletion:
          serializer.fromJson<DateTime>(json['scheduledForPermanentDeletion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fileId': serializer.toJson<String>(fileId),
      'deletedAt': serializer.toJson<DateTime>(deletedAt),
      'scheduledForPermanentDeletion':
          serializer.toJson<DateTime>(scheduledForPermanentDeletion),
    };
  }

  TrashEntry copyWith(
          {String? id,
          String? fileId,
          DateTime? deletedAt,
          DateTime? scheduledForPermanentDeletion}) =>
      TrashEntry(
        id: id ?? this.id,
        fileId: fileId ?? this.fileId,
        deletedAt: deletedAt ?? this.deletedAt,
        scheduledForPermanentDeletion:
            scheduledForPermanentDeletion ?? this.scheduledForPermanentDeletion,
      );
  TrashEntry copyWithCompanion(TrashCompanion data) {
    return TrashEntry(
      id: data.id.present ? data.id.value : this.id,
      fileId: data.fileId.present ? data.fileId.value : this.fileId,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      scheduledForPermanentDeletion: data.scheduledForPermanentDeletion.present
          ? data.scheduledForPermanentDeletion.value
          : this.scheduledForPermanentDeletion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrashEntry(')
          ..write('id: $id, ')
          ..write('fileId: $fileId, ')
          ..write('deletedAt: $deletedAt, ')
          ..write(
              'scheduledForPermanentDeletion: $scheduledForPermanentDeletion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, fileId, deletedAt, scheduledForPermanentDeletion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrashEntry &&
          other.id == this.id &&
          other.fileId == this.fileId &&
          other.deletedAt == this.deletedAt &&
          other.scheduledForPermanentDeletion ==
              this.scheduledForPermanentDeletion);
}

class TrashCompanion extends UpdateCompanion<TrashEntry> {
  final Value<String> id;
  final Value<String> fileId;
  final Value<DateTime> deletedAt;
  final Value<DateTime> scheduledForPermanentDeletion;
  final Value<int> rowid;
  const TrashCompanion({
    this.id = const Value.absent(),
    this.fileId = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.scheduledForPermanentDeletion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrashCompanion.insert({
    required String id,
    required String fileId,
    required DateTime deletedAt,
    required DateTime scheduledForPermanentDeletion,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        fileId = Value(fileId),
        deletedAt = Value(deletedAt),
        scheduledForPermanentDeletion = Value(scheduledForPermanentDeletion);
  static Insertable<TrashEntry> custom({
    Expression<String>? id,
    Expression<String>? fileId,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? scheduledForPermanentDeletion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileId != null) 'file_id': fileId,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (scheduledForPermanentDeletion != null)
        'scheduled_for_permanent_deletion': scheduledForPermanentDeletion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrashCompanion copyWith(
      {Value<String>? id,
      Value<String>? fileId,
      Value<DateTime>? deletedAt,
      Value<DateTime>? scheduledForPermanentDeletion,
      Value<int>? rowid}) {
    return TrashCompanion(
      id: id ?? this.id,
      fileId: fileId ?? this.fileId,
      deletedAt: deletedAt ?? this.deletedAt,
      scheduledForPermanentDeletion:
          scheduledForPermanentDeletion ?? this.scheduledForPermanentDeletion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fileId.present) {
      map['file_id'] = Variable<String>(fileId.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (scheduledForPermanentDeletion.present) {
      map['scheduled_for_permanent_deletion'] =
          Variable<DateTime>(scheduledForPermanentDeletion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrashCompanion(')
          ..write('id: $id, ')
          ..write('fileId: $fileId, ')
          ..write('deletedAt: $deletedAt, ')
          ..write(
              'scheduledForPermanentDeletion: $scheduledForPermanentDeletion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VaultsTable vaults = $VaultsTable(this);
  late final $FilesTable files = $FilesTable(this);
  late final $FoldersTable folders = $FoldersTable(this);
  late final $TrashTable trash = $TrashTable(this);
  late final FilesDao filesDao = FilesDao(this as AppDatabase);
  late final TrashDao trashDao = TrashDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [vaults, files, folders, trash];
}

typedef $$VaultsTableCreateCompanionBuilder = VaultsCompanion Function({
  required String id,
  required String name,
  Value<int> autoLockMinutes,
  Value<bool> enableFingerprint,
  Value<int> rowid,
});
typedef $$VaultsTableUpdateCompanionBuilder = VaultsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> autoLockMinutes,
  Value<bool> enableFingerprint,
  Value<int> rowid,
});

final class $$VaultsTableReferences
    extends BaseReferences<_$AppDatabase, $VaultsTable, VaultEntry> {
  $$VaultsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FilesTable, List<FileEntry>> _filesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.files,
          aliasName: 'vaults__id__files__vault_id');

  $$FilesTableProcessedTableManager get filesRefs {
    final manager = $$FilesTableTableManager($_db, $_db.files)
        .filter((f) => f.vaultId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_filesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FoldersTable, List<FolderEntry>>
      _foldersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.folders,
              aliasName: 'vaults__id__folders__vault_id');

  $$FoldersTableProcessedTableManager get foldersRefs {
    final manager = $$FoldersTableTableManager($_db, $_db.folders)
        .filter((f) => f.vaultId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_foldersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VaultsTableFilterComposer
    extends Composer<_$AppDatabase, $VaultsTable> {
  $$VaultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get autoLockMinutes => $composableBuilder(
      column: $table.autoLockMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get enableFingerprint => $composableBuilder(
      column: $table.enableFingerprint,
      builder: (column) => ColumnFilters(column));

  Expression<bool> filesRefs(
      Expression<bool> Function($$FilesTableFilterComposer f) f) {
    final $$FilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.files,
        getReferencedColumn: (t) => t.vaultId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FilesTableFilterComposer(
              $db: $db,
              $table: $db.files,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> foldersRefs(
      Expression<bool> Function($$FoldersTableFilterComposer f) f) {
    final $$FoldersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.folders,
        getReferencedColumn: (t) => t.vaultId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoldersTableFilterComposer(
              $db: $db,
              $table: $db.folders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VaultsTableOrderingComposer
    extends Composer<_$AppDatabase, $VaultsTable> {
  $$VaultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get autoLockMinutes => $composableBuilder(
      column: $table.autoLockMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get enableFingerprint => $composableBuilder(
      column: $table.enableFingerprint,
      builder: (column) => ColumnOrderings(column));
}

class $$VaultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VaultsTable> {
  $$VaultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get autoLockMinutes => $composableBuilder(
      column: $table.autoLockMinutes, builder: (column) => column);

  GeneratedColumn<bool> get enableFingerprint => $composableBuilder(
      column: $table.enableFingerprint, builder: (column) => column);

  Expression<T> filesRefs<T extends Object>(
      Expression<T> Function($$FilesTableAnnotationComposer a) f) {
    final $$FilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.files,
        getReferencedColumn: (t) => t.vaultId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FilesTableAnnotationComposer(
              $db: $db,
              $table: $db.files,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> foldersRefs<T extends Object>(
      Expression<T> Function($$FoldersTableAnnotationComposer a) f) {
    final $$FoldersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.folders,
        getReferencedColumn: (t) => t.vaultId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoldersTableAnnotationComposer(
              $db: $db,
              $table: $db.folders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VaultsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VaultsTable,
    VaultEntry,
    $$VaultsTableFilterComposer,
    $$VaultsTableOrderingComposer,
    $$VaultsTableAnnotationComposer,
    $$VaultsTableCreateCompanionBuilder,
    $$VaultsTableUpdateCompanionBuilder,
    (VaultEntry, $$VaultsTableReferences),
    VaultEntry,
    PrefetchHooks Function({bool filesRefs, bool foldersRefs})> {
  $$VaultsTableTableManager(_$AppDatabase db, $VaultsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VaultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VaultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VaultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> autoLockMinutes = const Value.absent(),
            Value<bool> enableFingerprint = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VaultsCompanion(
            id: id,
            name: name,
            autoLockMinutes: autoLockMinutes,
            enableFingerprint: enableFingerprint,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<int> autoLockMinutes = const Value.absent(),
            Value<bool> enableFingerprint = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VaultsCompanion.insert(
            id: id,
            name: name,
            autoLockMinutes: autoLockMinutes,
            enableFingerprint: enableFingerprint,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$VaultsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({filesRefs = false, foldersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (filesRefs) db.files,
                if (foldersRefs) db.folders
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (filesRefs)
                    await $_getPrefetchedData<VaultEntry, $VaultsTable,
                            FileEntry>(
                        currentTable: table,
                        referencedTable:
                            $$VaultsTableReferences._filesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VaultsTableReferences(db, table, p0).filesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.vaultId == item.id),
                        typedResults: items),
                  if (foldersRefs)
                    await $_getPrefetchedData<VaultEntry, $VaultsTable,
                            FolderEntry>(
                        currentTable: table,
                        referencedTable:
                            $$VaultsTableReferences._foldersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VaultsTableReferences(db, table, p0).foldersRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.vaultId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$VaultsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VaultsTable,
    VaultEntry,
    $$VaultsTableFilterComposer,
    $$VaultsTableOrderingComposer,
    $$VaultsTableAnnotationComposer,
    $$VaultsTableCreateCompanionBuilder,
    $$VaultsTableUpdateCompanionBuilder,
    (VaultEntry, $$VaultsTableReferences),
    VaultEntry,
    PrefetchHooks Function({bool filesRefs, bool foldersRefs})>;
typedef $$FilesTableCreateCompanionBuilder = FilesCompanion Function({
  required String id,
  required String vaultId,
  required String internalName,
  required String displayName,
  required int sizeBytes,
  required String mimeType,
  required DateTime dateAdded,
  required String encryptedFek,
  Value<String?> folderId,
  Value<bool> isFavorite,
  Value<int> rowid,
});
typedef $$FilesTableUpdateCompanionBuilder = FilesCompanion Function({
  Value<String> id,
  Value<String> vaultId,
  Value<String> internalName,
  Value<String> displayName,
  Value<int> sizeBytes,
  Value<String> mimeType,
  Value<DateTime> dateAdded,
  Value<String> encryptedFek,
  Value<String?> folderId,
  Value<bool> isFavorite,
  Value<int> rowid,
});

final class $$FilesTableReferences
    extends BaseReferences<_$AppDatabase, $FilesTable, FileEntry> {
  $$FilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VaultsTable _vaultIdTable(_$AppDatabase db) =>
      db.vaults.createAlias('files__vault_id__vaults__id');

  $$VaultsTableProcessedTableManager get vaultId {
    final $_column = $_itemColumn<String>('vault_id')!;

    final manager = $$VaultsTableTableManager($_db, $_db.vaults)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vaultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$TrashTable, List<TrashEntry>> _trashRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.trash,
          aliasName: 'files__id__trash__file_id');

  $$TrashTableProcessedTableManager get trashRefs {
    final manager = $$TrashTableTableManager($_db, $_db.trash)
        .filter((f) => f.fileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_trashRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FilesTableFilterComposer extends Composer<_$AppDatabase, $FilesTable> {
  $$FilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get internalName => $composableBuilder(
      column: $table.internalName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateAdded => $composableBuilder(
      column: $table.dateAdded, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get encryptedFek => $composableBuilder(
      column: $table.encryptedFek, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get folderId => $composableBuilder(
      column: $table.folderId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnFilters(column));

  $$VaultsTableFilterComposer get vaultId {
    final $$VaultsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.vaultId,
        referencedTable: $db.vaults,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VaultsTableFilterComposer(
              $db: $db,
              $table: $db.vaults,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> trashRefs(
      Expression<bool> Function($$TrashTableFilterComposer f) f) {
    final $$TrashTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.trash,
        getReferencedColumn: (t) => t.fileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TrashTableFilterComposer(
              $db: $db,
              $table: $db.trash,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FilesTableOrderingComposer
    extends Composer<_$AppDatabase, $FilesTable> {
  $$FilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get internalName => $composableBuilder(
      column: $table.internalName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateAdded => $composableBuilder(
      column: $table.dateAdded, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get encryptedFek => $composableBuilder(
      column: $table.encryptedFek,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get folderId => $composableBuilder(
      column: $table.folderId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnOrderings(column));

  $$VaultsTableOrderingComposer get vaultId {
    final $$VaultsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.vaultId,
        referencedTable: $db.vaults,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VaultsTableOrderingComposer(
              $db: $db,
              $table: $db.vaults,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FilesTable> {
  $$FilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get internalName => $composableBuilder(
      column: $table.internalName, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<DateTime> get dateAdded =>
      $composableBuilder(column: $table.dateAdded, builder: (column) => column);

  GeneratedColumn<String> get encryptedFek => $composableBuilder(
      column: $table.encryptedFek, builder: (column) => column);

  GeneratedColumn<String> get folderId =>
      $composableBuilder(column: $table.folderId, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => column);

  $$VaultsTableAnnotationComposer get vaultId {
    final $$VaultsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.vaultId,
        referencedTable: $db.vaults,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VaultsTableAnnotationComposer(
              $db: $db,
              $table: $db.vaults,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> trashRefs<T extends Object>(
      Expression<T> Function($$TrashTableAnnotationComposer a) f) {
    final $$TrashTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.trash,
        getReferencedColumn: (t) => t.fileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TrashTableAnnotationComposer(
              $db: $db,
              $table: $db.trash,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FilesTable,
    FileEntry,
    $$FilesTableFilterComposer,
    $$FilesTableOrderingComposer,
    $$FilesTableAnnotationComposer,
    $$FilesTableCreateCompanionBuilder,
    $$FilesTableUpdateCompanionBuilder,
    (FileEntry, $$FilesTableReferences),
    FileEntry,
    PrefetchHooks Function({bool vaultId, bool trashRefs})> {
  $$FilesTableTableManager(_$AppDatabase db, $FilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> vaultId = const Value.absent(),
            Value<String> internalName = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<int> sizeBytes = const Value.absent(),
            Value<String> mimeType = const Value.absent(),
            Value<DateTime> dateAdded = const Value.absent(),
            Value<String> encryptedFek = const Value.absent(),
            Value<String?> folderId = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FilesCompanion(
            id: id,
            vaultId: vaultId,
            internalName: internalName,
            displayName: displayName,
            sizeBytes: sizeBytes,
            mimeType: mimeType,
            dateAdded: dateAdded,
            encryptedFek: encryptedFek,
            folderId: folderId,
            isFavorite: isFavorite,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String vaultId,
            required String internalName,
            required String displayName,
            required int sizeBytes,
            required String mimeType,
            required DateTime dateAdded,
            required String encryptedFek,
            Value<String?> folderId = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FilesCompanion.insert(
            id: id,
            vaultId: vaultId,
            internalName: internalName,
            displayName: displayName,
            sizeBytes: sizeBytes,
            mimeType: mimeType,
            dateAdded: dateAdded,
            encryptedFek: encryptedFek,
            folderId: folderId,
            isFavorite: isFavorite,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$FilesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({vaultId = false, trashRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (trashRefs) db.trash],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (vaultId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.vaultId,
                    referencedTable: $$FilesTableReferences._vaultIdTable(db),
                    referencedColumn:
                        $$FilesTableReferences._vaultIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (trashRefs)
                    await $_getPrefetchedData<FileEntry, $FilesTable,
                            TrashEntry>(
                        currentTable: table,
                        referencedTable:
                            $$FilesTableReferences._trashRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FilesTableReferences(db, table, p0).trashRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.fileId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FilesTable,
    FileEntry,
    $$FilesTableFilterComposer,
    $$FilesTableOrderingComposer,
    $$FilesTableAnnotationComposer,
    $$FilesTableCreateCompanionBuilder,
    $$FilesTableUpdateCompanionBuilder,
    (FileEntry, $$FilesTableReferences),
    FileEntry,
    PrefetchHooks Function({bool vaultId, bool trashRefs})>;
typedef $$FoldersTableCreateCompanionBuilder = FoldersCompanion Function({
  required String id,
  required String vaultId,
  required String name,
  Value<String?> parentId,
  Value<int> rowid,
});
typedef $$FoldersTableUpdateCompanionBuilder = FoldersCompanion Function({
  Value<String> id,
  Value<String> vaultId,
  Value<String> name,
  Value<String?> parentId,
  Value<int> rowid,
});

final class $$FoldersTableReferences
    extends BaseReferences<_$AppDatabase, $FoldersTable, FolderEntry> {
  $$FoldersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VaultsTable _vaultIdTable(_$AppDatabase db) =>
      db.vaults.createAlias('folders__vault_id__vaults__id');

  $$VaultsTableProcessedTableManager get vaultId {
    final $_column = $_itemColumn<String>('vault_id')!;

    final manager = $$VaultsTableTableManager($_db, $_db.vaults)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vaultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FoldersTableFilterComposer
    extends Composer<_$AppDatabase, $FoldersTable> {
  $$FoldersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnFilters(column));

  $$VaultsTableFilterComposer get vaultId {
    final $$VaultsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.vaultId,
        referencedTable: $db.vaults,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VaultsTableFilterComposer(
              $db: $db,
              $table: $db.vaults,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoldersTableOrderingComposer
    extends Composer<_$AppDatabase, $FoldersTable> {
  $$FoldersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnOrderings(column));

  $$VaultsTableOrderingComposer get vaultId {
    final $$VaultsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.vaultId,
        referencedTable: $db.vaults,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VaultsTableOrderingComposer(
              $db: $db,
              $table: $db.vaults,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoldersTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoldersTable> {
  $$FoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  $$VaultsTableAnnotationComposer get vaultId {
    final $$VaultsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.vaultId,
        referencedTable: $db.vaults,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VaultsTableAnnotationComposer(
              $db: $db,
              $table: $db.vaults,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoldersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoldersTable,
    FolderEntry,
    $$FoldersTableFilterComposer,
    $$FoldersTableOrderingComposer,
    $$FoldersTableAnnotationComposer,
    $$FoldersTableCreateCompanionBuilder,
    $$FoldersTableUpdateCompanionBuilder,
    (FolderEntry, $$FoldersTableReferences),
    FolderEntry,
    PrefetchHooks Function({bool vaultId})> {
  $$FoldersTableTableManager(_$AppDatabase db, $FoldersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> vaultId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> parentId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FoldersCompanion(
            id: id,
            vaultId: vaultId,
            name: name,
            parentId: parentId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String vaultId,
            required String name,
            Value<String?> parentId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FoldersCompanion.insert(
            id: id,
            vaultId: vaultId,
            name: name,
            parentId: parentId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$FoldersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({vaultId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (vaultId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.vaultId,
                    referencedTable: $$FoldersTableReferences._vaultIdTable(db),
                    referencedColumn:
                        $$FoldersTableReferences._vaultIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FoldersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FoldersTable,
    FolderEntry,
    $$FoldersTableFilterComposer,
    $$FoldersTableOrderingComposer,
    $$FoldersTableAnnotationComposer,
    $$FoldersTableCreateCompanionBuilder,
    $$FoldersTableUpdateCompanionBuilder,
    (FolderEntry, $$FoldersTableReferences),
    FolderEntry,
    PrefetchHooks Function({bool vaultId})>;
typedef $$TrashTableCreateCompanionBuilder = TrashCompanion Function({
  required String id,
  required String fileId,
  required DateTime deletedAt,
  required DateTime scheduledForPermanentDeletion,
  Value<int> rowid,
});
typedef $$TrashTableUpdateCompanionBuilder = TrashCompanion Function({
  Value<String> id,
  Value<String> fileId,
  Value<DateTime> deletedAt,
  Value<DateTime> scheduledForPermanentDeletion,
  Value<int> rowid,
});

final class $$TrashTableReferences
    extends BaseReferences<_$AppDatabase, $TrashTable, TrashEntry> {
  $$TrashTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FilesTable _fileIdTable(_$AppDatabase db) =>
      db.files.createAlias('trash__file_id__files__id');

  $$FilesTableProcessedTableManager get fileId {
    final $_column = $_itemColumn<String>('file_id')!;

    final manager = $$FilesTableTableManager($_db, $_db.files)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TrashTableFilterComposer extends Composer<_$AppDatabase, $TrashTable> {
  $$TrashTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledForPermanentDeletion =>
      $composableBuilder(
          column: $table.scheduledForPermanentDeletion,
          builder: (column) => ColumnFilters(column));

  $$FilesTableFilterComposer get fileId {
    final $$FilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fileId,
        referencedTable: $db.files,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FilesTableFilterComposer(
              $db: $db,
              $table: $db.files,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TrashTableOrderingComposer
    extends Composer<_$AppDatabase, $TrashTable> {
  $$TrashTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledForPermanentDeletion =>
      $composableBuilder(
          column: $table.scheduledForPermanentDeletion,
          builder: (column) => ColumnOrderings(column));

  $$FilesTableOrderingComposer get fileId {
    final $$FilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fileId,
        referencedTable: $db.files,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FilesTableOrderingComposer(
              $db: $db,
              $table: $db.files,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TrashTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrashTable> {
  $$TrashTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledForPermanentDeletion =>
      $composableBuilder(
          column: $table.scheduledForPermanentDeletion,
          builder: (column) => column);

  $$FilesTableAnnotationComposer get fileId {
    final $$FilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fileId,
        referencedTable: $db.files,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FilesTableAnnotationComposer(
              $db: $db,
              $table: $db.files,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TrashTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TrashTable,
    TrashEntry,
    $$TrashTableFilterComposer,
    $$TrashTableOrderingComposer,
    $$TrashTableAnnotationComposer,
    $$TrashTableCreateCompanionBuilder,
    $$TrashTableUpdateCompanionBuilder,
    (TrashEntry, $$TrashTableReferences),
    TrashEntry,
    PrefetchHooks Function({bool fileId})> {
  $$TrashTableTableManager(_$AppDatabase db, $TrashTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrashTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrashTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrashTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> fileId = const Value.absent(),
            Value<DateTime> deletedAt = const Value.absent(),
            Value<DateTime> scheduledForPermanentDeletion =
                const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TrashCompanion(
            id: id,
            fileId: fileId,
            deletedAt: deletedAt,
            scheduledForPermanentDeletion: scheduledForPermanentDeletion,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String fileId,
            required DateTime deletedAt,
            required DateTime scheduledForPermanentDeletion,
            Value<int> rowid = const Value.absent(),
          }) =>
              TrashCompanion.insert(
            id: id,
            fileId: fileId,
            deletedAt: deletedAt,
            scheduledForPermanentDeletion: scheduledForPermanentDeletion,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TrashTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({fileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (fileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fileId,
                    referencedTable: $$TrashTableReferences._fileIdTable(db),
                    referencedColumn:
                        $$TrashTableReferences._fileIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TrashTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TrashTable,
    TrashEntry,
    $$TrashTableFilterComposer,
    $$TrashTableOrderingComposer,
    $$TrashTableAnnotationComposer,
    $$TrashTableCreateCompanionBuilder,
    $$TrashTableUpdateCompanionBuilder,
    (TrashEntry, $$TrashTableReferences),
    TrashEntry,
    PrefetchHooks Function({bool fileId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VaultsTableTableManager get vaults =>
      $$VaultsTableTableManager(_db, _db.vaults);
  $$FilesTableTableManager get files =>
      $$FilesTableTableManager(_db, _db.files);
  $$FoldersTableTableManager get folders =>
      $$FoldersTableTableManager(_db, _db.folders);
  $$TrashTableTableManager get trash =>
      $$TrashTableTableManager(_db, _db.trash);
}
