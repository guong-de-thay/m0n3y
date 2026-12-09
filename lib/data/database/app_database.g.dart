// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedNameMeta = const VerificationMeta(
    'normalizedName',
  );
  @override
  late final GeneratedColumn<String> normalizedName = GeneratedColumn<String>(
    'normalized_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TxType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TxType>($CategoriesTable.$convertertype);
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<int> colorHex = GeneratedColumn<int>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    normalizedName,
    type,
    colorHex,
    iconName,
    isDefault,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized_name')) {
      context.handle(
        _normalizedNameMeta,
        normalizedName.isAcceptableOrUnknown(
          data['normalized_name']!,
          _normalizedNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedNameMeta);
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    } else if (isInserting) {
      context.missing(_colorHexMeta);
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    } else if (isInserting) {
      context.missing(_iconNameMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {normalizedName, type},
  ];
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalizedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_name'],
      )!,
      type: $CategoriesTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_hex'],
      )!,
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TxType, String, String> $convertertype =
      const EnumNameConverter<TxType>(TxType.values);
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final int id;
  final String name;

  /// `name.trim().toLowerCase()` — khóa so khớp khi sync CSV (bất biến I4).
  final String normalizedName;
  final TxType type;
  final int colorHex;
  final String iconName;
  final bool isDefault;
  final DateTime createdAt;
  const CategoryRow({
    required this.id,
    required this.name,
    required this.normalizedName,
    required this.type,
    required this.colorHex,
    required this.iconName,
    required this.isDefault,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['normalized_name'] = Variable<String>(normalizedName);
    {
      map['type'] = Variable<String>(
        $CategoriesTable.$convertertype.toSql(type),
      );
    }
    map['color_hex'] = Variable<int>(colorHex);
    map['icon_name'] = Variable<String>(iconName);
    map['is_default'] = Variable<bool>(isDefault);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      normalizedName: Value(normalizedName),
      type: Value(type),
      colorHex: Value(colorHex),
      iconName: Value(iconName),
      isDefault: Value(isDefault),
      createdAt: Value(createdAt),
    );
  }

  factory CategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      normalizedName: serializer.fromJson<String>(json['normalizedName']),
      type: $CategoriesTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      colorHex: serializer.fromJson<int>(json['colorHex']),
      iconName: serializer.fromJson<String>(json['iconName']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'normalizedName': serializer.toJson<String>(normalizedName),
      'type': serializer.toJson<String>(
        $CategoriesTable.$convertertype.toJson(type),
      ),
      'colorHex': serializer.toJson<int>(colorHex),
      'iconName': serializer.toJson<String>(iconName),
      'isDefault': serializer.toJson<bool>(isDefault),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CategoryRow copyWith({
    int? id,
    String? name,
    String? normalizedName,
    TxType? type,
    int? colorHex,
    String? iconName,
    bool? isDefault,
    DateTime? createdAt,
  }) => CategoryRow(
    id: id ?? this.id,
    name: name ?? this.name,
    normalizedName: normalizedName ?? this.normalizedName,
    type: type ?? this.type,
    colorHex: colorHex ?? this.colorHex,
    iconName: iconName ?? this.iconName,
    isDefault: isDefault ?? this.isDefault,
    createdAt: createdAt ?? this.createdAt,
  );
  CategoryRow copyWithCompanion(CategoriesCompanion data) {
    return CategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      normalizedName: data.normalizedName.present
          ? data.normalizedName.value
          : this.normalizedName,
      type: data.type.present ? data.type.value : this.type,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('type: $type, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconName: $iconName, ')
          ..write('isDefault: $isDefault, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    normalizedName,
    type,
    colorHex,
    iconName,
    isDefault,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.normalizedName == this.normalizedName &&
          other.type == this.type &&
          other.colorHex == this.colorHex &&
          other.iconName == this.iconName &&
          other.isDefault == this.isDefault &&
          other.createdAt == this.createdAt);
}

class CategoriesCompanion extends UpdateCompanion<CategoryRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> normalizedName;
  final Value<TxType> type;
  final Value<int> colorHex;
  final Value<String> iconName;
  final Value<bool> isDefault;
  final Value<DateTime> createdAt;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.normalizedName = const Value.absent(),
    this.type = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.iconName = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String normalizedName,
    required TxType type,
    required int colorHex,
    required String iconName,
    this.isDefault = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       normalizedName = Value(normalizedName),
       type = Value(type),
       colorHex = Value(colorHex),
       iconName = Value(iconName);
  static Insertable<CategoryRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? normalizedName,
    Expression<String>? type,
    Expression<int>? colorHex,
    Expression<String>? iconName,
    Expression<bool>? isDefault,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (normalizedName != null) 'normalized_name': normalizedName,
      if (type != null) 'type': type,
      if (colorHex != null) 'color_hex': colorHex,
      if (iconName != null) 'icon_name': iconName,
      if (isDefault != null) 'is_default': isDefault,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? normalizedName,
    Value<TxType>? type,
    Value<int>? colorHex,
    Value<String>? iconName,
    Value<bool>? isDefault,
    Value<DateTime>? createdAt,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      normalizedName: normalizedName ?? this.normalizedName,
      type: type ?? this.type,
      colorHex: colorHex ?? this.colorHex,
      iconName: iconName ?? this.iconName,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalizedName.present) {
      map['normalized_name'] = Variable<String>(normalizedName.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $CategoriesTable.$convertertype.toSql(type.value),
      );
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<int>(colorHex.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('normalizedName: $normalizedName, ')
          ..write('type: $type, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconName: $iconName, ')
          ..write('isDefault: $isDefault, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SyncBatchesTable extends SyncBatches
    with TableInfo<$SyncBatchesTable, SyncBatchRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncBatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _totalRowsMeta = const VerificationMeta(
    'totalRows',
  );
  @override
  late final GeneratedColumn<int> totalRows = GeneratedColumn<int>(
    'total_rows',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _importedRowsMeta = const VerificationMeta(
    'importedRows',
  );
  @override
  late final GeneratedColumn<int> importedRows = GeneratedColumn<int>(
    'imported_rows',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SyncStatus>($SyncBatchesTable.$converterstatus);
  static const VerificationMeta _errorLogMeta = const VerificationMeta(
    'errorLog',
  );
  @override
  late final GeneratedColumn<String> errorLog = GeneratedColumn<String>(
    'error_log',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncedAt,
    totalRows,
    importedRows,
    status,
    errorLog,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncBatchRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('total_rows')) {
      context.handle(
        _totalRowsMeta,
        totalRows.isAcceptableOrUnknown(data['total_rows']!, _totalRowsMeta),
      );
    }
    if (data.containsKey('imported_rows')) {
      context.handle(
        _importedRowsMeta,
        importedRows.isAcceptableOrUnknown(
          data['imported_rows']!,
          _importedRowsMeta,
        ),
      );
    }
    if (data.containsKey('error_log')) {
      context.handle(
        _errorLogMeta,
        errorLog.isAcceptableOrUnknown(data['error_log']!, _errorLogMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncBatchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncBatchRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      )!,
      totalRows: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_rows'],
      )!,
      importedRows: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_rows'],
      )!,
      status: $SyncBatchesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      errorLog: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_log'],
      ),
    );
  }

  @override
  $SyncBatchesTable createAlias(String alias) {
    return $SyncBatchesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $converterstatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class SyncBatchRow extends DataClass implements Insertable<SyncBatchRow> {
  final int id;
  final DateTime syncedAt;
  final int totalRows;
  final int importedRows;
  final SyncStatus status;
  final String? errorLog;
  const SyncBatchRow({
    required this.id,
    required this.syncedAt,
    required this.totalRows,
    required this.importedRows,
    required this.status,
    this.errorLog,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['synced_at'] = Variable<DateTime>(syncedAt);
    map['total_rows'] = Variable<int>(totalRows);
    map['imported_rows'] = Variable<int>(importedRows);
    {
      map['status'] = Variable<String>(
        $SyncBatchesTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || errorLog != null) {
      map['error_log'] = Variable<String>(errorLog);
    }
    return map;
  }

  SyncBatchesCompanion toCompanion(bool nullToAbsent) {
    return SyncBatchesCompanion(
      id: Value(id),
      syncedAt: Value(syncedAt),
      totalRows: Value(totalRows),
      importedRows: Value(importedRows),
      status: Value(status),
      errorLog: errorLog == null && nullToAbsent
          ? const Value.absent()
          : Value(errorLog),
    );
  }

  factory SyncBatchRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncBatchRow(
      id: serializer.fromJson<int>(json['id']),
      syncedAt: serializer.fromJson<DateTime>(json['syncedAt']),
      totalRows: serializer.fromJson<int>(json['totalRows']),
      importedRows: serializer.fromJson<int>(json['importedRows']),
      status: $SyncBatchesTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      errorLog: serializer.fromJson<String?>(json['errorLog']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncedAt': serializer.toJson<DateTime>(syncedAt),
      'totalRows': serializer.toJson<int>(totalRows),
      'importedRows': serializer.toJson<int>(importedRows),
      'status': serializer.toJson<String>(
        $SyncBatchesTable.$converterstatus.toJson(status),
      ),
      'errorLog': serializer.toJson<String?>(errorLog),
    };
  }

  SyncBatchRow copyWith({
    int? id,
    DateTime? syncedAt,
    int? totalRows,
    int? importedRows,
    SyncStatus? status,
    Value<String?> errorLog = const Value.absent(),
  }) => SyncBatchRow(
    id: id ?? this.id,
    syncedAt: syncedAt ?? this.syncedAt,
    totalRows: totalRows ?? this.totalRows,
    importedRows: importedRows ?? this.importedRows,
    status: status ?? this.status,
    errorLog: errorLog.present ? errorLog.value : this.errorLog,
  );
  SyncBatchRow copyWithCompanion(SyncBatchesCompanion data) {
    return SyncBatchRow(
      id: data.id.present ? data.id.value : this.id,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      totalRows: data.totalRows.present ? data.totalRows.value : this.totalRows,
      importedRows: data.importedRows.present
          ? data.importedRows.value
          : this.importedRows,
      status: data.status.present ? data.status.value : this.status,
      errorLog: data.errorLog.present ? data.errorLog.value : this.errorLog,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncBatchRow(')
          ..write('id: $id, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('totalRows: $totalRows, ')
          ..write('importedRows: $importedRows, ')
          ..write('status: $status, ')
          ..write('errorLog: $errorLog')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, syncedAt, totalRows, importedRows, status, errorLog);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncBatchRow &&
          other.id == this.id &&
          other.syncedAt == this.syncedAt &&
          other.totalRows == this.totalRows &&
          other.importedRows == this.importedRows &&
          other.status == this.status &&
          other.errorLog == this.errorLog);
}

class SyncBatchesCompanion extends UpdateCompanion<SyncBatchRow> {
  final Value<int> id;
  final Value<DateTime> syncedAt;
  final Value<int> totalRows;
  final Value<int> importedRows;
  final Value<SyncStatus> status;
  final Value<String?> errorLog;
  const SyncBatchesCompanion({
    this.id = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.totalRows = const Value.absent(),
    this.importedRows = const Value.absent(),
    this.status = const Value.absent(),
    this.errorLog = const Value.absent(),
  });
  SyncBatchesCompanion.insert({
    this.id = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.totalRows = const Value.absent(),
    this.importedRows = const Value.absent(),
    required SyncStatus status,
    this.errorLog = const Value.absent(),
  }) : status = Value(status);
  static Insertable<SyncBatchRow> custom({
    Expression<int>? id,
    Expression<DateTime>? syncedAt,
    Expression<int>? totalRows,
    Expression<int>? importedRows,
    Expression<String>? status,
    Expression<String>? errorLog,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (totalRows != null) 'total_rows': totalRows,
      if (importedRows != null) 'imported_rows': importedRows,
      if (status != null) 'status': status,
      if (errorLog != null) 'error_log': errorLog,
    });
  }

  SyncBatchesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? syncedAt,
    Value<int>? totalRows,
    Value<int>? importedRows,
    Value<SyncStatus>? status,
    Value<String?>? errorLog,
  }) {
    return SyncBatchesCompanion(
      id: id ?? this.id,
      syncedAt: syncedAt ?? this.syncedAt,
      totalRows: totalRows ?? this.totalRows,
      importedRows: importedRows ?? this.importedRows,
      status: status ?? this.status,
      errorLog: errorLog ?? this.errorLog,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (totalRows.present) {
      map['total_rows'] = Variable<int>(totalRows.value);
    }
    if (importedRows.present) {
      map['imported_rows'] = Variable<int>(importedRows.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $SyncBatchesTable.$converterstatus.toSql(status.value),
      );
    }
    if (errorLog.present) {
      map['error_log'] = Variable<String>(errorLog.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncBatchesCompanion(')
          ..write('id: $id, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('totalRows: $totalRows, ')
          ..write('importedRows: $importedRows, ')
          ..write('status: $status, ')
          ..write('errorLog: $errorLog')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, TransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _yearMonthMeta = const VerificationMeta(
    'yearMonth',
  );
  @override
  late final GeneratedColumn<String> yearMonth = GeneratedColumn<String>(
    'year_month',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TxType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TxType>($TransactionsTable.$convertertype);
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isNotableMeta = const VerificationMeta(
    'isNotable',
  );
  @override
  late final GeneratedColumn<bool> isNotable = GeneratedColumn<bool>(
    'is_notable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_notable" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TxSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TxSource>($TransactionsTable.$convertersource);
  static const VerificationMeta _syncBatchIdMeta = const VerificationMeta(
    'syncBatchId',
  );
  @override
  late final GeneratedColumn<int> syncBatchId = GeneratedColumn<int>(
    'sync_batch_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sync_batches (id)',
    ),
  );
  static const VerificationMeta _merchantNameMeta = const VerificationMeta(
    'merchantName',
  );
  @override
  late final GeneratedColumn<String> merchantName = GeneratedColumn<String>(
    'merchant_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiptImagePathMeta = const VerificationMeta(
    'receiptImagePath',
  );
  @override
  late final GeneratedColumn<String> receiptImagePath = GeneratedColumn<String>(
    'receipt_image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _externalRefMeta = const VerificationMeta(
    'externalRef',
  );
  @override
  late final GeneratedColumn<String> externalRef = GeneratedColumn<String>(
    'external_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transactionDate,
    yearMonth,
    type,
    categoryId,
    amount,
    note,
    isNotable,
    source,
    syncBatchId,
    merchantName,
    receiptImagePath,
    externalRef,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('year_month')) {
      context.handle(
        _yearMonthMeta,
        yearMonth.isAcceptableOrUnknown(data['year_month']!, _yearMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMonthMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('is_notable')) {
      context.handle(
        _isNotableMeta,
        isNotable.isAcceptableOrUnknown(data['is_notable']!, _isNotableMeta),
      );
    }
    if (data.containsKey('sync_batch_id')) {
      context.handle(
        _syncBatchIdMeta,
        syncBatchId.isAcceptableOrUnknown(
          data['sync_batch_id']!,
          _syncBatchIdMeta,
        ),
      );
    }
    if (data.containsKey('merchant_name')) {
      context.handle(
        _merchantNameMeta,
        merchantName.isAcceptableOrUnknown(
          data['merchant_name']!,
          _merchantNameMeta,
        ),
      );
    }
    if (data.containsKey('receipt_image_path')) {
      context.handle(
        _receiptImagePathMeta,
        receiptImagePath.isAcceptableOrUnknown(
          data['receipt_image_path']!,
          _receiptImagePathMeta,
        ),
      );
    }
    if (data.containsKey('external_ref')) {
      context.handle(
        _externalRefMeta,
        externalRef.isAcceptableOrUnknown(
          data['external_ref']!,
          _externalRefMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      yearMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}year_month'],
      )!,
      type: $TransactionsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      isNotable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_notable'],
      )!,
      source: $TransactionsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      syncBatchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_batch_id'],
      ),
      merchantName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_name'],
      ),
      receiptImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_image_path'],
      ),
      externalRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_ref'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TxType, String, String> $convertertype =
      const EnumNameConverter<TxType>(TxType.values);
  static TypeConverter<TxSource, String> $convertersource =
      const TxSourceConverter();
}

class TransactionRow extends DataClass implements Insertable<TransactionRow> {
  final int id;

  /// Ngày thực tế phát sinh (hỗ trợ backdate). Mọi báo cáo tính theo cột này.
  final DateTime transactionDate;

  /// `YYYY-MM`, do [TransactionsDao] tự tính từ `transactionDate`.
  final String yearMonth;
  final TxType type;
  final int categoryId;

  /// VNĐ, INTEGER — TUYỆT ĐỐI KHÔNG dùng Real (bất biến I1).
  final int amount;
  final String note;
  final bool isNotable;
  final TxSource source;
  final int? syncBatchId;
  final String? merchantName;
  final String? receiptImagePath;
  final String? externalRef;

  /// Thời điểm bản ghi được lưu vào DB (KHÔNG dùng cho báo cáo).
  final DateTime createdAt;
  const TransactionRow({
    required this.id,
    required this.transactionDate,
    required this.yearMonth,
    required this.type,
    required this.categoryId,
    required this.amount,
    required this.note,
    required this.isNotable,
    required this.source,
    this.syncBatchId,
    this.merchantName,
    this.receiptImagePath,
    this.externalRef,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    map['year_month'] = Variable<String>(yearMonth);
    {
      map['type'] = Variable<String>(
        $TransactionsTable.$convertertype.toSql(type),
      );
    }
    map['category_id'] = Variable<int>(categoryId);
    map['amount'] = Variable<int>(amount);
    map['note'] = Variable<String>(note);
    map['is_notable'] = Variable<bool>(isNotable);
    {
      map['source'] = Variable<String>(
        $TransactionsTable.$convertersource.toSql(source),
      );
    }
    if (!nullToAbsent || syncBatchId != null) {
      map['sync_batch_id'] = Variable<int>(syncBatchId);
    }
    if (!nullToAbsent || merchantName != null) {
      map['merchant_name'] = Variable<String>(merchantName);
    }
    if (!nullToAbsent || receiptImagePath != null) {
      map['receipt_image_path'] = Variable<String>(receiptImagePath);
    }
    if (!nullToAbsent || externalRef != null) {
      map['external_ref'] = Variable<String>(externalRef);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      transactionDate: Value(transactionDate),
      yearMonth: Value(yearMonth),
      type: Value(type),
      categoryId: Value(categoryId),
      amount: Value(amount),
      note: Value(note),
      isNotable: Value(isNotable),
      source: Value(source),
      syncBatchId: syncBatchId == null && nullToAbsent
          ? const Value.absent()
          : Value(syncBatchId),
      merchantName: merchantName == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantName),
      receiptImagePath: receiptImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptImagePath),
      externalRef: externalRef == null && nullToAbsent
          ? const Value.absent()
          : Value(externalRef),
      createdAt: Value(createdAt),
    );
  }

  factory TransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionRow(
      id: serializer.fromJson<int>(json['id']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      yearMonth: serializer.fromJson<String>(json['yearMonth']),
      type: $TransactionsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      amount: serializer.fromJson<int>(json['amount']),
      note: serializer.fromJson<String>(json['note']),
      isNotable: serializer.fromJson<bool>(json['isNotable']),
      source: serializer.fromJson<TxSource>(json['source']),
      syncBatchId: serializer.fromJson<int?>(json['syncBatchId']),
      merchantName: serializer.fromJson<String?>(json['merchantName']),
      receiptImagePath: serializer.fromJson<String?>(json['receiptImagePath']),
      externalRef: serializer.fromJson<String?>(json['externalRef']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'yearMonth': serializer.toJson<String>(yearMonth),
      'type': serializer.toJson<String>(
        $TransactionsTable.$convertertype.toJson(type),
      ),
      'categoryId': serializer.toJson<int>(categoryId),
      'amount': serializer.toJson<int>(amount),
      'note': serializer.toJson<String>(note),
      'isNotable': serializer.toJson<bool>(isNotable),
      'source': serializer.toJson<TxSource>(source),
      'syncBatchId': serializer.toJson<int?>(syncBatchId),
      'merchantName': serializer.toJson<String?>(merchantName),
      'receiptImagePath': serializer.toJson<String?>(receiptImagePath),
      'externalRef': serializer.toJson<String?>(externalRef),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TransactionRow copyWith({
    int? id,
    DateTime? transactionDate,
    String? yearMonth,
    TxType? type,
    int? categoryId,
    int? amount,
    String? note,
    bool? isNotable,
    TxSource? source,
    Value<int?> syncBatchId = const Value.absent(),
    Value<String?> merchantName = const Value.absent(),
    Value<String?> receiptImagePath = const Value.absent(),
    Value<String?> externalRef = const Value.absent(),
    DateTime? createdAt,
  }) => TransactionRow(
    id: id ?? this.id,
    transactionDate: transactionDate ?? this.transactionDate,
    yearMonth: yearMonth ?? this.yearMonth,
    type: type ?? this.type,
    categoryId: categoryId ?? this.categoryId,
    amount: amount ?? this.amount,
    note: note ?? this.note,
    isNotable: isNotable ?? this.isNotable,
    source: source ?? this.source,
    syncBatchId: syncBatchId.present ? syncBatchId.value : this.syncBatchId,
    merchantName: merchantName.present ? merchantName.value : this.merchantName,
    receiptImagePath: receiptImagePath.present
        ? receiptImagePath.value
        : this.receiptImagePath,
    externalRef: externalRef.present ? externalRef.value : this.externalRef,
    createdAt: createdAt ?? this.createdAt,
  );
  TransactionRow copyWithCompanion(TransactionsCompanion data) {
    return TransactionRow(
      id: data.id.present ? data.id.value : this.id,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      yearMonth: data.yearMonth.present ? data.yearMonth.value : this.yearMonth,
      type: data.type.present ? data.type.value : this.type,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amount: data.amount.present ? data.amount.value : this.amount,
      note: data.note.present ? data.note.value : this.note,
      isNotable: data.isNotable.present ? data.isNotable.value : this.isNotable,
      source: data.source.present ? data.source.value : this.source,
      syncBatchId: data.syncBatchId.present
          ? data.syncBatchId.value
          : this.syncBatchId,
      merchantName: data.merchantName.present
          ? data.merchantName.value
          : this.merchantName,
      receiptImagePath: data.receiptImagePath.present
          ? data.receiptImagePath.value
          : this.receiptImagePath,
      externalRef: data.externalRef.present
          ? data.externalRef.value
          : this.externalRef,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionRow(')
          ..write('id: $id, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('yearMonth: $yearMonth, ')
          ..write('type: $type, ')
          ..write('categoryId: $categoryId, ')
          ..write('amount: $amount, ')
          ..write('note: $note, ')
          ..write('isNotable: $isNotable, ')
          ..write('source: $source, ')
          ..write('syncBatchId: $syncBatchId, ')
          ..write('merchantName: $merchantName, ')
          ..write('receiptImagePath: $receiptImagePath, ')
          ..write('externalRef: $externalRef, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transactionDate,
    yearMonth,
    type,
    categoryId,
    amount,
    note,
    isNotable,
    source,
    syncBatchId,
    merchantName,
    receiptImagePath,
    externalRef,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionRow &&
          other.id == this.id &&
          other.transactionDate == this.transactionDate &&
          other.yearMonth == this.yearMonth &&
          other.type == this.type &&
          other.categoryId == this.categoryId &&
          other.amount == this.amount &&
          other.note == this.note &&
          other.isNotable == this.isNotable &&
          other.source == this.source &&
          other.syncBatchId == this.syncBatchId &&
          other.merchantName == this.merchantName &&
          other.receiptImagePath == this.receiptImagePath &&
          other.externalRef == this.externalRef &&
          other.createdAt == this.createdAt);
}

class TransactionsCompanion extends UpdateCompanion<TransactionRow> {
  final Value<int> id;
  final Value<DateTime> transactionDate;
  final Value<String> yearMonth;
  final Value<TxType> type;
  final Value<int> categoryId;
  final Value<int> amount;
  final Value<String> note;
  final Value<bool> isNotable;
  final Value<TxSource> source;
  final Value<int?> syncBatchId;
  final Value<String?> merchantName;
  final Value<String?> receiptImagePath;
  final Value<String?> externalRef;
  final Value<DateTime> createdAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.yearMonth = const Value.absent(),
    this.type = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amount = const Value.absent(),
    this.note = const Value.absent(),
    this.isNotable = const Value.absent(),
    this.source = const Value.absent(),
    this.syncBatchId = const Value.absent(),
    this.merchantName = const Value.absent(),
    this.receiptImagePath = const Value.absent(),
    this.externalRef = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime transactionDate,
    required String yearMonth,
    required TxType type,
    required int categoryId,
    required int amount,
    this.note = const Value.absent(),
    this.isNotable = const Value.absent(),
    required TxSource source,
    this.syncBatchId = const Value.absent(),
    this.merchantName = const Value.absent(),
    this.receiptImagePath = const Value.absent(),
    this.externalRef = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : transactionDate = Value(transactionDate),
       yearMonth = Value(yearMonth),
       type = Value(type),
       categoryId = Value(categoryId),
       amount = Value(amount),
       source = Value(source);
  static Insertable<TransactionRow> custom({
    Expression<int>? id,
    Expression<DateTime>? transactionDate,
    Expression<String>? yearMonth,
    Expression<String>? type,
    Expression<int>? categoryId,
    Expression<int>? amount,
    Expression<String>? note,
    Expression<bool>? isNotable,
    Expression<String>? source,
    Expression<int>? syncBatchId,
    Expression<String>? merchantName,
    Expression<String>? receiptImagePath,
    Expression<String>? externalRef,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (yearMonth != null) 'year_month': yearMonth,
      if (type != null) 'type': type,
      if (categoryId != null) 'category_id': categoryId,
      if (amount != null) 'amount': amount,
      if (note != null) 'note': note,
      if (isNotable != null) 'is_notable': isNotable,
      if (source != null) 'source': source,
      if (syncBatchId != null) 'sync_batch_id': syncBatchId,
      if (merchantName != null) 'merchant_name': merchantName,
      if (receiptImagePath != null) 'receipt_image_path': receiptImagePath,
      if (externalRef != null) 'external_ref': externalRef,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? transactionDate,
    Value<String>? yearMonth,
    Value<TxType>? type,
    Value<int>? categoryId,
    Value<int>? amount,
    Value<String>? note,
    Value<bool>? isNotable,
    Value<TxSource>? source,
    Value<int?>? syncBatchId,
    Value<String?>? merchantName,
    Value<String?>? receiptImagePath,
    Value<String?>? externalRef,
    Value<DateTime>? createdAt,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      transactionDate: transactionDate ?? this.transactionDate,
      yearMonth: yearMonth ?? this.yearMonth,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      amount: amount ?? this.amount,
      note: note ?? this.note,
      isNotable: isNotable ?? this.isNotable,
      source: source ?? this.source,
      syncBatchId: syncBatchId ?? this.syncBatchId,
      merchantName: merchantName ?? this.merchantName,
      receiptImagePath: receiptImagePath ?? this.receiptImagePath,
      externalRef: externalRef ?? this.externalRef,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (yearMonth.present) {
      map['year_month'] = Variable<String>(yearMonth.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $TransactionsTable.$convertertype.toSql(type.value),
      );
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isNotable.present) {
      map['is_notable'] = Variable<bool>(isNotable.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $TransactionsTable.$convertersource.toSql(source.value),
      );
    }
    if (syncBatchId.present) {
      map['sync_batch_id'] = Variable<int>(syncBatchId.value);
    }
    if (merchantName.present) {
      map['merchant_name'] = Variable<String>(merchantName.value);
    }
    if (receiptImagePath.present) {
      map['receipt_image_path'] = Variable<String>(receiptImagePath.value);
    }
    if (externalRef.present) {
      map['external_ref'] = Variable<String>(externalRef.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('yearMonth: $yearMonth, ')
          ..write('type: $type, ')
          ..write('categoryId: $categoryId, ')
          ..write('amount: $amount, ')
          ..write('note: $note, ')
          ..write('isNotable: $isNotable, ')
          ..write('source: $source, ')
          ..write('syncBatchId: $syncBatchId, ')
          ..write('merchantName: $merchantName, ')
          ..write('receiptImagePath: $receiptImagePath, ')
          ..write('externalRef: $externalRef, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FixedExpensesTable extends FixedExpenses
    with TableInfo<$FixedExpensesTable, FixedExpenseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FixedExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startYearMonthMeta = const VerificationMeta(
    'startYearMonth',
  );
  @override
  late final GeneratedColumn<String> startYearMonth = GeneratedColumn<String>(
    'start_year_month',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endYearMonthMeta = const VerificationMeta(
    'endYearMonth',
  );
  @override
  late final GeneratedColumn<String> endYearMonth = GeneratedColumn<String>(
    'end_year_month',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    categoryId,
    amount,
    startYearMonth,
    endYearMonth,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fixed_expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<FixedExpenseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('start_year_month')) {
      context.handle(
        _startYearMonthMeta,
        startYearMonth.isAcceptableOrUnknown(
          data['start_year_month']!,
          _startYearMonthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startYearMonthMeta);
    }
    if (data.containsKey('end_year_month')) {
      context.handle(
        _endYearMonthMeta,
        endYearMonth.isAcceptableOrUnknown(
          data['end_year_month']!,
          _endYearMonthMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FixedExpenseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FixedExpenseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      startYearMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_year_month'],
      )!,
      endYearMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_year_month'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FixedExpensesTable createAlias(String alias) {
    return $FixedExpensesTable(attachedDatabase, alias);
  }
}

class FixedExpenseRow extends DataClass implements Insertable<FixedExpenseRow> {
  final int id;
  final String name;
  final int categoryId;

  /// VNĐ, INTEGER — TUYỆT ĐỐI KHÔNG dùng Real (bất biến I1).
  final int amount;

  /// `YYYY-MM` tháng đầu tiên áp dụng (mặc định là tháng tạo).
  final String startYearMonth;

  /// `YYYY-MM` tháng cuối còn áp dụng; `null` là đang dùng.
  final String? endYearMonth;
  final DateTime createdAt;
  const FixedExpenseRow({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.amount,
    required this.startYearMonth,
    this.endYearMonth,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['category_id'] = Variable<int>(categoryId);
    map['amount'] = Variable<int>(amount);
    map['start_year_month'] = Variable<String>(startYearMonth);
    if (!nullToAbsent || endYearMonth != null) {
      map['end_year_month'] = Variable<String>(endYearMonth);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FixedExpensesCompanion toCompanion(bool nullToAbsent) {
    return FixedExpensesCompanion(
      id: Value(id),
      name: Value(name),
      categoryId: Value(categoryId),
      amount: Value(amount),
      startYearMonth: Value(startYearMonth),
      endYearMonth: endYearMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(endYearMonth),
      createdAt: Value(createdAt),
    );
  }

  factory FixedExpenseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FixedExpenseRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      amount: serializer.fromJson<int>(json['amount']),
      startYearMonth: serializer.fromJson<String>(json['startYearMonth']),
      endYearMonth: serializer.fromJson<String?>(json['endYearMonth']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'categoryId': serializer.toJson<int>(categoryId),
      'amount': serializer.toJson<int>(amount),
      'startYearMonth': serializer.toJson<String>(startYearMonth),
      'endYearMonth': serializer.toJson<String?>(endYearMonth),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FixedExpenseRow copyWith({
    int? id,
    String? name,
    int? categoryId,
    int? amount,
    String? startYearMonth,
    Value<String?> endYearMonth = const Value.absent(),
    DateTime? createdAt,
  }) => FixedExpenseRow(
    id: id ?? this.id,
    name: name ?? this.name,
    categoryId: categoryId ?? this.categoryId,
    amount: amount ?? this.amount,
    startYearMonth: startYearMonth ?? this.startYearMonth,
    endYearMonth: endYearMonth.present ? endYearMonth.value : this.endYearMonth,
    createdAt: createdAt ?? this.createdAt,
  );
  FixedExpenseRow copyWithCompanion(FixedExpensesCompanion data) {
    return FixedExpenseRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amount: data.amount.present ? data.amount.value : this.amount,
      startYearMonth: data.startYearMonth.present
          ? data.startYearMonth.value
          : this.startYearMonth,
      endYearMonth: data.endYearMonth.present
          ? data.endYearMonth.value
          : this.endYearMonth,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FixedExpenseRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('amount: $amount, ')
          ..write('startYearMonth: $startYearMonth, ')
          ..write('endYearMonth: $endYearMonth, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    categoryId,
    amount,
    startYearMonth,
    endYearMonth,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FixedExpenseRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.categoryId == this.categoryId &&
          other.amount == this.amount &&
          other.startYearMonth == this.startYearMonth &&
          other.endYearMonth == this.endYearMonth &&
          other.createdAt == this.createdAt);
}

class FixedExpensesCompanion extends UpdateCompanion<FixedExpenseRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> categoryId;
  final Value<int> amount;
  final Value<String> startYearMonth;
  final Value<String?> endYearMonth;
  final Value<DateTime> createdAt;
  const FixedExpensesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amount = const Value.absent(),
    this.startYearMonth = const Value.absent(),
    this.endYearMonth = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FixedExpensesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int categoryId,
    required int amount,
    required String startYearMonth,
    this.endYearMonth = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       categoryId = Value(categoryId),
       amount = Value(amount),
       startYearMonth = Value(startYearMonth);
  static Insertable<FixedExpenseRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? categoryId,
    Expression<int>? amount,
    Expression<String>? startYearMonth,
    Expression<String>? endYearMonth,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (categoryId != null) 'category_id': categoryId,
      if (amount != null) 'amount': amount,
      if (startYearMonth != null) 'start_year_month': startYearMonth,
      if (endYearMonth != null) 'end_year_month': endYearMonth,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FixedExpensesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? categoryId,
    Value<int>? amount,
    Value<String>? startYearMonth,
    Value<String?>? endYearMonth,
    Value<DateTime>? createdAt,
  }) {
    return FixedExpensesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      amount: amount ?? this.amount,
      startYearMonth: startYearMonth ?? this.startYearMonth,
      endYearMonth: endYearMonth ?? this.endYearMonth,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (startYearMonth.present) {
      map['start_year_month'] = Variable<String>(startYearMonth.value);
    }
    if (endYearMonth.present) {
      map['end_year_month'] = Variable<String>(endYearMonth.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FixedExpensesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('amount: $amount, ')
          ..write('startYearMonth: $startYearMonth, ')
          ..write('endYearMonth: $endYearMonth, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FixedExpenseEntriesTable extends FixedExpenseEntries
    with TableInfo<$FixedExpenseEntriesTable, FixedExpenseEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FixedExpenseEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fixedExpenseIdMeta = const VerificationMeta(
    'fixedExpenseId',
  );
  @override
  late final GeneratedColumn<int> fixedExpenseId = GeneratedColumn<int>(
    'fixed_expense_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES fixed_expenses (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _yearMonthMeta = const VerificationMeta(
    'yearMonth',
  );
  @override
  late final GeneratedColumn<String> yearMonth = GeneratedColumn<String>(
    'year_month',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FixedEntryStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FixedEntryStatus>(
        $FixedExpenseEntriesTable.$converterstatus,
      );
  static const VerificationMeta _resolvedYearMonthMeta = const VerificationMeta(
    'resolvedYearMonth',
  );
  @override
  late final GeneratedColumn<String> resolvedYearMonth =
      GeneratedColumn<String>(
        'resolved_year_month',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _transactionIdMeta = const VerificationMeta(
    'transactionId',
  );
  @override
  late final GeneratedColumn<int> transactionId = GeneratedColumn<int>(
    'transaction_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transactions (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fixedExpenseId,
    yearMonth,
    status,
    resolvedYearMonth,
    transactionId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fixed_expense_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FixedExpenseEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fixed_expense_id')) {
      context.handle(
        _fixedExpenseIdMeta,
        fixedExpenseId.isAcceptableOrUnknown(
          data['fixed_expense_id']!,
          _fixedExpenseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fixedExpenseIdMeta);
    }
    if (data.containsKey('year_month')) {
      context.handle(
        _yearMonthMeta,
        yearMonth.isAcceptableOrUnknown(data['year_month']!, _yearMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMonthMeta);
    }
    if (data.containsKey('resolved_year_month')) {
      context.handle(
        _resolvedYearMonthMeta,
        resolvedYearMonth.isAcceptableOrUnknown(
          data['resolved_year_month']!,
          _resolvedYearMonthMeta,
        ),
      );
    }
    if (data.containsKey('transaction_id')) {
      context.handle(
        _transactionIdMeta,
        transactionId.isAcceptableOrUnknown(
          data['transaction_id']!,
          _transactionIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {fixedExpenseId, yearMonth},
  ];
  @override
  FixedExpenseEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FixedExpenseEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fixedExpenseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_expense_id'],
      )!,
      yearMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}year_month'],
      )!,
      status: $FixedExpenseEntriesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      resolvedYearMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolved_year_month'],
      ),
      transactionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaction_id'],
      ),
    );
  }

  @override
  $FixedExpenseEntriesTable createAlias(String alias) {
    return $FixedExpenseEntriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FixedEntryStatus, String, String> $converterstatus =
      const EnumNameConverter<FixedEntryStatus>(FixedEntryStatus.values);
}

class FixedExpenseEntryRow extends DataClass
    implements Insertable<FixedExpenseEntryRow> {
  final int id;
  final int fixedExpenseId;

  /// `YYYY-MM` tháng gốc của khoản.
  final String yearMonth;
  final FixedEntryStatus status;

  /// `YYYY-MM` tháng xác nhận đã trả hoặc không cần trả; `null` khi `unpaid`.
  final String? resolvedYearMonth;

  /// Giao dịch Chi đã tạo khi `paid`. Xóa giao dịch thì dòng này tự xóa theo,
  /// khoản quay về trạng thái chưa xử lý.
  final int? transactionId;
  const FixedExpenseEntryRow({
    required this.id,
    required this.fixedExpenseId,
    required this.yearMonth,
    required this.status,
    this.resolvedYearMonth,
    this.transactionId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fixed_expense_id'] = Variable<int>(fixedExpenseId);
    map['year_month'] = Variable<String>(yearMonth);
    {
      map['status'] = Variable<String>(
        $FixedExpenseEntriesTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || resolvedYearMonth != null) {
      map['resolved_year_month'] = Variable<String>(resolvedYearMonth);
    }
    if (!nullToAbsent || transactionId != null) {
      map['transaction_id'] = Variable<int>(transactionId);
    }
    return map;
  }

  FixedExpenseEntriesCompanion toCompanion(bool nullToAbsent) {
    return FixedExpenseEntriesCompanion(
      id: Value(id),
      fixedExpenseId: Value(fixedExpenseId),
      yearMonth: Value(yearMonth),
      status: Value(status),
      resolvedYearMonth: resolvedYearMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedYearMonth),
      transactionId: transactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionId),
    );
  }

  factory FixedExpenseEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FixedExpenseEntryRow(
      id: serializer.fromJson<int>(json['id']),
      fixedExpenseId: serializer.fromJson<int>(json['fixedExpenseId']),
      yearMonth: serializer.fromJson<String>(json['yearMonth']),
      status: $FixedExpenseEntriesTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      resolvedYearMonth: serializer.fromJson<String?>(
        json['resolvedYearMonth'],
      ),
      transactionId: serializer.fromJson<int?>(json['transactionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fixedExpenseId': serializer.toJson<int>(fixedExpenseId),
      'yearMonth': serializer.toJson<String>(yearMonth),
      'status': serializer.toJson<String>(
        $FixedExpenseEntriesTable.$converterstatus.toJson(status),
      ),
      'resolvedYearMonth': serializer.toJson<String?>(resolvedYearMonth),
      'transactionId': serializer.toJson<int?>(transactionId),
    };
  }

  FixedExpenseEntryRow copyWith({
    int? id,
    int? fixedExpenseId,
    String? yearMonth,
    FixedEntryStatus? status,
    Value<String?> resolvedYearMonth = const Value.absent(),
    Value<int?> transactionId = const Value.absent(),
  }) => FixedExpenseEntryRow(
    id: id ?? this.id,
    fixedExpenseId: fixedExpenseId ?? this.fixedExpenseId,
    yearMonth: yearMonth ?? this.yearMonth,
    status: status ?? this.status,
    resolvedYearMonth: resolvedYearMonth.present
        ? resolvedYearMonth.value
        : this.resolvedYearMonth,
    transactionId: transactionId.present
        ? transactionId.value
        : this.transactionId,
  );
  FixedExpenseEntryRow copyWithCompanion(FixedExpenseEntriesCompanion data) {
    return FixedExpenseEntryRow(
      id: data.id.present ? data.id.value : this.id,
      fixedExpenseId: data.fixedExpenseId.present
          ? data.fixedExpenseId.value
          : this.fixedExpenseId,
      yearMonth: data.yearMonth.present ? data.yearMonth.value : this.yearMonth,
      status: data.status.present ? data.status.value : this.status,
      resolvedYearMonth: data.resolvedYearMonth.present
          ? data.resolvedYearMonth.value
          : this.resolvedYearMonth,
      transactionId: data.transactionId.present
          ? data.transactionId.value
          : this.transactionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FixedExpenseEntryRow(')
          ..write('id: $id, ')
          ..write('fixedExpenseId: $fixedExpenseId, ')
          ..write('yearMonth: $yearMonth, ')
          ..write('status: $status, ')
          ..write('resolvedYearMonth: $resolvedYearMonth, ')
          ..write('transactionId: $transactionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fixedExpenseId,
    yearMonth,
    status,
    resolvedYearMonth,
    transactionId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FixedExpenseEntryRow &&
          other.id == this.id &&
          other.fixedExpenseId == this.fixedExpenseId &&
          other.yearMonth == this.yearMonth &&
          other.status == this.status &&
          other.resolvedYearMonth == this.resolvedYearMonth &&
          other.transactionId == this.transactionId);
}

class FixedExpenseEntriesCompanion
    extends UpdateCompanion<FixedExpenseEntryRow> {
  final Value<int> id;
  final Value<int> fixedExpenseId;
  final Value<String> yearMonth;
  final Value<FixedEntryStatus> status;
  final Value<String?> resolvedYearMonth;
  final Value<int?> transactionId;
  const FixedExpenseEntriesCompanion({
    this.id = const Value.absent(),
    this.fixedExpenseId = const Value.absent(),
    this.yearMonth = const Value.absent(),
    this.status = const Value.absent(),
    this.resolvedYearMonth = const Value.absent(),
    this.transactionId = const Value.absent(),
  });
  FixedExpenseEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int fixedExpenseId,
    required String yearMonth,
    required FixedEntryStatus status,
    this.resolvedYearMonth = const Value.absent(),
    this.transactionId = const Value.absent(),
  }) : fixedExpenseId = Value(fixedExpenseId),
       yearMonth = Value(yearMonth),
       status = Value(status);
  static Insertable<FixedExpenseEntryRow> custom({
    Expression<int>? id,
    Expression<int>? fixedExpenseId,
    Expression<String>? yearMonth,
    Expression<String>? status,
    Expression<String>? resolvedYearMonth,
    Expression<int>? transactionId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fixedExpenseId != null) 'fixed_expense_id': fixedExpenseId,
      if (yearMonth != null) 'year_month': yearMonth,
      if (status != null) 'status': status,
      if (resolvedYearMonth != null) 'resolved_year_month': resolvedYearMonth,
      if (transactionId != null) 'transaction_id': transactionId,
    });
  }

  FixedExpenseEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? fixedExpenseId,
    Value<String>? yearMonth,
    Value<FixedEntryStatus>? status,
    Value<String?>? resolvedYearMonth,
    Value<int?>? transactionId,
  }) {
    return FixedExpenseEntriesCompanion(
      id: id ?? this.id,
      fixedExpenseId: fixedExpenseId ?? this.fixedExpenseId,
      yearMonth: yearMonth ?? this.yearMonth,
      status: status ?? this.status,
      resolvedYearMonth: resolvedYearMonth ?? this.resolvedYearMonth,
      transactionId: transactionId ?? this.transactionId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fixedExpenseId.present) {
      map['fixed_expense_id'] = Variable<int>(fixedExpenseId.value);
    }
    if (yearMonth.present) {
      map['year_month'] = Variable<String>(yearMonth.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $FixedExpenseEntriesTable.$converterstatus.toSql(status.value),
      );
    }
    if (resolvedYearMonth.present) {
      map['resolved_year_month'] = Variable<String>(resolvedYearMonth.value);
    }
    if (transactionId.present) {
      map['transaction_id'] = Variable<int>(transactionId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FixedExpenseEntriesCompanion(')
          ..write('id: $id, ')
          ..write('fixedExpenseId: $fixedExpenseId, ')
          ..write('yearMonth: $yearMonth, ')
          ..write('status: $status, ')
          ..write('resolvedYearMonth: $resolvedYearMonth, ')
          ..write('transactionId: $transactionId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $SyncBatchesTable syncBatches = $SyncBatchesTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $FixedExpensesTable fixedExpenses = $FixedExpensesTable(this);
  late final $FixedExpenseEntriesTable fixedExpenseEntries =
      $FixedExpenseEntriesTable(this);
  late final Index idxTransactionsDate = Index(
    'idx_transactions_date',
    'CREATE INDEX idx_transactions_date ON transactions (transaction_date DESC)',
  );
  late final Index idxTransactionsYmType = Index(
    'idx_transactions_ym_type',
    'CREATE INDEX idx_transactions_ym_type ON transactions (year_month, type)',
  );
  late final CategoriesDao categoriesDao = CategoriesDao(this as AppDatabase);
  late final TransactionsDao transactionsDao = TransactionsDao(
    this as AppDatabase,
  );
  late final FixedExpensesDao fixedExpensesDao = FixedExpensesDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    syncBatches,
    transactions,
    fixedExpenses,
    fixedExpenseEntries,
    idxTransactionsDate,
    idxTransactionsYmType,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'fixed_expenses',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fixed_expense_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transactions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fixed_expense_entries', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String name,
  required String normalizedName,
  required TxType type,
  required int colorHex,
  required String iconName,
  Value<bool> isDefault,
  Value<DateTime> createdAt,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> normalizedName,
  Value<TxType> type,
  Value<int> colorHex,
  Value<String> iconName,
  Value<bool> isDefault,
  Value<DateTime> createdAt,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'categories__id__transactions__category_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FixedExpensesTable, List<FixedExpenseRow>>
  _fixedExpensesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fixedExpenses,
    aliasName: 'categories__id__fixed_expenses__category_id',
  );

  $$FixedExpensesTableProcessedTableManager get fixedExpensesRefs {
    final manager = $$FixedExpensesTableTableManager(
      $_db,
      $_db.fixedExpenses,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fixedExpensesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TxType, TxType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fixedExpensesRefs(
    Expression<bool> Function($$FixedExpensesTableFilterComposer f) f,
  ) {
    final $$FixedExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fixedExpenses,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpensesTableFilterComposer(
            $db: $db,
            $table: $db.fixedExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalizedName => $composableBuilder(
    column: $table.normalizedName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<TxType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fixedExpensesRefs<T extends Object>(
    Expression<T> Function($$FixedExpensesTableAnnotationComposer a) f,
  ) {
    final $$FixedExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fixedExpenses,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.fixedExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryRow,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (CategoryRow, $$CategoriesTableReferences),
          CategoryRow,
          PrefetchHooks Function({
            bool transactionsRefs,
            bool fixedExpensesRefs,
          })
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalizedName = const Value.absent(),
                Value<TxType> type = const Value.absent(),
                Value<int> colorHex = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                normalizedName: normalizedName,
                type: type,
                colorHex: colorHex,
                iconName: iconName,
                isDefault: isDefault,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String normalizedName,
                required TxType type,
                required int colorHex,
                required String iconName,
                Value<bool> isDefault = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                normalizedName: normalizedName,
                type: type,
                colorHex: colorHex,
                iconName: iconName,
                isDefault: isDefault,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, CategoryRow>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({transactionsRefs = false, fixedExpensesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionsRefs) db.transactions,
                    if (fixedExpensesRefs) db.fixedExpenses,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoryRow,
                          $CategoriesTable,
                          TransactionRow,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (fixedExpensesRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoryRow,
                          $CategoriesTable,
                          FixedExpenseRow,
                          $FixedExpensesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._fixedExpensesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).fixedExpensesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryRow,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (CategoryRow, $$CategoriesTableReferences),
      CategoryRow,
      PrefetchHooks Function({bool transactionsRefs, bool fixedExpensesRefs})
    >;
typedef $$SyncBatchesTableCreateCompanionBuilder =
    SyncBatchesCompanion Function({
      Value<int> id,
      Value<DateTime> syncedAt,
      Value<int> totalRows,
      Value<int> importedRows,
      required SyncStatus status,
      Value<String?> errorLog,
    });
typedef $$SyncBatchesTableUpdateCompanionBuilder =
    SyncBatchesCompanion Function({
      Value<int> id,
      Value<DateTime> syncedAt,
      Value<int> totalRows,
      Value<int> importedRows,
      Value<SyncStatus> status,
      Value<String?> errorLog,
    });

final class $$SyncBatchesTableReferences
    extends BaseReferences<_$AppDatabase, $SyncBatchesTable, SyncBatchRow> {
  $$SyncBatchesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'sync_batches__id__transactions__sync_batch_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.syncBatchId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SyncBatchesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncBatchesTable> {
  $$SyncBatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRows => $composableBuilder(
    column: $table.totalRows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedRows => $composableBuilder(
    column: $table.importedRows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get errorLog => $composableBuilder(
    column: $table.errorLog,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.syncBatchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SyncBatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncBatchesTable> {
  $$SyncBatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRows => $composableBuilder(
    column: $table.totalRows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedRows => $composableBuilder(
    column: $table.importedRows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorLog => $composableBuilder(
    column: $table.errorLog,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncBatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncBatchesTable> {
  $$SyncBatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<int> get totalRows =>
      $composableBuilder(column: $table.totalRows, builder: (column) => column);

  GeneratedColumn<int> get importedRows => $composableBuilder(
    column: $table.importedRows,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SyncStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get errorLog =>
      $composableBuilder(column: $table.errorLog, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.syncBatchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SyncBatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncBatchesTable,
          SyncBatchRow,
          $$SyncBatchesTableFilterComposer,
          $$SyncBatchesTableOrderingComposer,
          $$SyncBatchesTableAnnotationComposer,
          $$SyncBatchesTableCreateCompanionBuilder,
          $$SyncBatchesTableUpdateCompanionBuilder,
          (SyncBatchRow, $$SyncBatchesTableReferences),
          SyncBatchRow,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$SyncBatchesTableTableManager(_$AppDatabase db, $SyncBatchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncBatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncBatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncBatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> syncedAt = const Value.absent(),
                Value<int> totalRows = const Value.absent(),
                Value<int> importedRows = const Value.absent(),
                Value<SyncStatus> status = const Value.absent(),
                Value<String?> errorLog = const Value.absent(),
              }) => SyncBatchesCompanion(
                id: id,
                syncedAt: syncedAt,
                totalRows: totalRows,
                importedRows: importedRows,
                status: status,
                errorLog: errorLog,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> syncedAt = const Value.absent(),
                Value<int> totalRows = const Value.absent(),
                Value<int> importedRows = const Value.absent(),
                required SyncStatus status,
                Value<String?> errorLog = const Value.absent(),
              }) => SyncBatchesCompanion.insert(
                id: id,
                syncedAt: syncedAt,
                totalRows: totalRows,
                importedRows: importedRows,
                status: status,
                errorLog: errorLog,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncBatchesTable, SyncBatchRow>(table),
                  $$SyncBatchesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      SyncBatchRow,
                      $SyncBatchesTable,
                      TransactionRow,
                      $TransactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SyncBatchesTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SyncBatchesTableReferences(
                            db,
                            table,
                            p0,
                          ).transactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'sync_batch_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SyncBatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncBatchesTable,
      SyncBatchRow,
      $$SyncBatchesTableFilterComposer,
      $$SyncBatchesTableOrderingComposer,
      $$SyncBatchesTableAnnotationComposer,
      $$SyncBatchesTableCreateCompanionBuilder,
      $$SyncBatchesTableUpdateCompanionBuilder,
      (SyncBatchRow, $$SyncBatchesTableReferences),
      SyncBatchRow,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      required DateTime transactionDate,
      required String yearMonth,
      required TxType type,
      required int categoryId,
      required int amount,
      Value<String> note,
      Value<bool> isNotable,
      required TxSource source,
      Value<int?> syncBatchId,
      Value<String?> merchantName,
      Value<String?> receiptImagePath,
      Value<String?> externalRef,
      Value<DateTime> createdAt,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<DateTime> transactionDate,
      Value<String> yearMonth,
      Value<TxType> type,
      Value<int> categoryId,
      Value<int> amount,
      Value<String> note,
      Value<bool> isNotable,
      Value<TxSource> source,
      Value<int?> syncBatchId,
      Value<String?> merchantName,
      Value<String?> receiptImagePath,
      Value<String?> externalRef,
      Value<DateTime> createdAt,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, TransactionRow> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('transactions__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SyncBatchesTable _syncBatchIdTable(_$AppDatabase db) => db.syncBatches
      .createAlias('transactions__sync_batch_id__sync_batches__id');

  $$SyncBatchesTableProcessedTableManager? get syncBatchId {
    final $_column = $_itemColumn<int>('sync_batch_id');
    if ($_column == null) return null;
    final manager = $$SyncBatchesTableTableManager(
      $_db,
      $_db.syncBatches,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_syncBatchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $FixedExpenseEntriesTable,
    List<FixedExpenseEntryRow>
  >
  _fixedExpenseEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.fixedExpenseEntries,
        aliasName: 'transactions__id__fixed_expense_entries__transaction_id',
      );

  $$FixedExpenseEntriesTableProcessedTableManager get fixedExpenseEntriesRefs {
    final manager = $$FixedExpenseEntriesTableTableManager(
      $_db,
      $_db.fixedExpenseEntries,
    ).filter((f) => f.transactionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _fixedExpenseEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yearMonth => $composableBuilder(
    column: $table.yearMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TxType, TxType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNotable => $composableBuilder(
    column: $table.isNotable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TxSource, TxSource, String> get source =>
      $composableBuilder(
        column: $table.source,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptImagePath => $composableBuilder(
    column: $table.receiptImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalRef => $composableBuilder(
    column: $table.externalRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SyncBatchesTableFilterComposer get syncBatchId {
    final $$SyncBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncBatchId,
      referencedTable: $db.syncBatches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncBatchesTableFilterComposer(
            $db: $db,
            $table: $db.syncBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> fixedExpenseEntriesRefs(
    Expression<bool> Function($$FixedExpenseEntriesTableFilterComposer f) f,
  ) {
    final $$FixedExpenseEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fixedExpenseEntries,
      getReferencedColumn: (t) => t.transactionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpenseEntriesTableFilterComposer(
            $db: $db,
            $table: $db.fixedExpenseEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yearMonth => $composableBuilder(
    column: $table.yearMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNotable => $composableBuilder(
    column: $table.isNotable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptImagePath => $composableBuilder(
    column: $table.receiptImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalRef => $composableBuilder(
    column: $table.externalRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SyncBatchesTableOrderingComposer get syncBatchId {
    final $$SyncBatchesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncBatchId,
      referencedTable: $db.syncBatches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncBatchesTableOrderingComposer(
            $db: $db,
            $table: $db.syncBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get yearMonth =>
      $composableBuilder(column: $table.yearMonth, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TxType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isNotable =>
      $composableBuilder(column: $table.isNotable, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TxSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiptImagePath => $composableBuilder(
    column: $table.receiptImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get externalRef => $composableBuilder(
    column: $table.externalRef,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SyncBatchesTableAnnotationComposer get syncBatchId {
    final $$SyncBatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncBatchId,
      referencedTable: $db.syncBatches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncBatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.syncBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> fixedExpenseEntriesRefs<T extends Object>(
    Expression<T> Function($$FixedExpenseEntriesTableAnnotationComposer a) f,
  ) {
    final $$FixedExpenseEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.fixedExpenseEntries,
          getReferencedColumn: (t) => t.transactionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FixedExpenseEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.fixedExpenseEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          TransactionRow,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (TransactionRow, $$TransactionsTableReferences),
          TransactionRow,
          PrefetchHooks Function({
            bool categoryId,
            bool syncBatchId,
            bool fixedExpenseEntriesRefs,
          })
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<String> yearMonth = const Value.absent(),
                Value<TxType> type = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> isNotable = const Value.absent(),
                Value<TxSource> source = const Value.absent(),
                Value<int?> syncBatchId = const Value.absent(),
                Value<String?> merchantName = const Value.absent(),
                Value<String?> receiptImagePath = const Value.absent(),
                Value<String?> externalRef = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                transactionDate: transactionDate,
                yearMonth: yearMonth,
                type: type,
                categoryId: categoryId,
                amount: amount,
                note: note,
                isNotable: isNotable,
                source: source,
                syncBatchId: syncBatchId,
                merchantName: merchantName,
                receiptImagePath: receiptImagePath,
                externalRef: externalRef,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime transactionDate,
                required String yearMonth,
                required TxType type,
                required int categoryId,
                required int amount,
                Value<String> note = const Value.absent(),
                Value<bool> isNotable = const Value.absent(),
                required TxSource source,
                Value<int?> syncBatchId = const Value.absent(),
                Value<String?> merchantName = const Value.absent(),
                Value<String?> receiptImagePath = const Value.absent(),
                Value<String?> externalRef = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                transactionDate: transactionDate,
                yearMonth: yearMonth,
                type: type,
                categoryId: categoryId,
                amount: amount,
                note: note,
                isNotable: isNotable,
                source: source,
                syncBatchId: syncBatchId,
                merchantName: merchantName,
                receiptImagePath: receiptImagePath,
                externalRef: externalRef,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, TransactionRow>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                syncBatchId = false,
                fixedExpenseEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (fixedExpenseEntriesRefs) db.fixedExpenseEntries,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$TransactionsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (syncBatchId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.syncBatchId,
                            referencedTable: $$TransactionsTableReferences
                                ._syncBatchIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._syncBatchIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (fixedExpenseEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          TransactionRow,
                          $TransactionsTable,
                          FixedExpenseEntryRow,
                          $FixedExpenseEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TransactionsTableReferences
                              ._fixedExpenseEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransactionsTableReferences(
                                db,
                                table,
                                p0,
                              ).fixedExpenseEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'transaction_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      TransactionRow,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (TransactionRow, $$TransactionsTableReferences),
      TransactionRow,
      PrefetchHooks Function({
        bool categoryId,
        bool syncBatchId,
        bool fixedExpenseEntriesRefs,
      })
    >;
typedef $$FixedExpensesTableCreateCompanionBuilder =
    FixedExpensesCompanion Function({
      Value<int> id,
      required String name,
      required int categoryId,
      required int amount,
      required String startYearMonth,
      Value<String?> endYearMonth,
      Value<DateTime> createdAt,
    });
typedef $$FixedExpensesTableUpdateCompanionBuilder =
    FixedExpensesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> categoryId,
      Value<int> amount,
      Value<String> startYearMonth,
      Value<String?> endYearMonth,
      Value<DateTime> createdAt,
    });

final class $$FixedExpensesTableReferences
    extends
        BaseReferences<_$AppDatabase, $FixedExpensesTable, FixedExpenseRow> {
  $$FixedExpensesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('fixed_expenses__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $FixedExpenseEntriesTable,
    List<FixedExpenseEntryRow>
  >
  _fixedExpenseEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.fixedExpenseEntries,
        aliasName:
            'fixed_expenses__id__fixed_expense_entries__fixed_expense_id',
      );

  $$FixedExpenseEntriesTableProcessedTableManager get fixedExpenseEntriesRefs {
    final manager = $$FixedExpenseEntriesTableTableManager(
      $_db,
      $_db.fixedExpenseEntries,
    ).filter((f) => f.fixedExpenseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _fixedExpenseEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FixedExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $FixedExpensesTable> {
  $$FixedExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startYearMonth => $composableBuilder(
    column: $table.startYearMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endYearMonth => $composableBuilder(
    column: $table.endYearMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> fixedExpenseEntriesRefs(
    Expression<bool> Function($$FixedExpenseEntriesTableFilterComposer f) f,
  ) {
    final $$FixedExpenseEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fixedExpenseEntries,
      getReferencedColumn: (t) => t.fixedExpenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpenseEntriesTableFilterComposer(
            $db: $db,
            $table: $db.fixedExpenseEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FixedExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $FixedExpensesTable> {
  $$FixedExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startYearMonth => $composableBuilder(
    column: $table.startYearMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endYearMonth => $composableBuilder(
    column: $table.endYearMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FixedExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FixedExpensesTable> {
  $$FixedExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get startYearMonth => $composableBuilder(
    column: $table.startYearMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endYearMonth => $composableBuilder(
    column: $table.endYearMonth,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> fixedExpenseEntriesRefs<T extends Object>(
    Expression<T> Function($$FixedExpenseEntriesTableAnnotationComposer a) f,
  ) {
    final $$FixedExpenseEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.fixedExpenseEntries,
          getReferencedColumn: (t) => t.fixedExpenseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FixedExpenseEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.fixedExpenseEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$FixedExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FixedExpensesTable,
          FixedExpenseRow,
          $$FixedExpensesTableFilterComposer,
          $$FixedExpensesTableOrderingComposer,
          $$FixedExpensesTableAnnotationComposer,
          $$FixedExpensesTableCreateCompanionBuilder,
          $$FixedExpensesTableUpdateCompanionBuilder,
          (FixedExpenseRow, $$FixedExpensesTableReferences),
          FixedExpenseRow,
          PrefetchHooks Function({
            bool categoryId,
            bool fixedExpenseEntriesRefs,
          })
        > {
  $$FixedExpensesTableTableManager(_$AppDatabase db, $FixedExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FixedExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FixedExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FixedExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> startYearMonth = const Value.absent(),
                Value<String?> endYearMonth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FixedExpensesCompanion(
                id: id,
                name: name,
                categoryId: categoryId,
                amount: amount,
                startYearMonth: startYearMonth,
                endYearMonth: endYearMonth,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int categoryId,
                required int amount,
                required String startYearMonth,
                Value<String?> endYearMonth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FixedExpensesCompanion.insert(
                id: id,
                name: name,
                categoryId: categoryId,
                amount: amount,
                startYearMonth: startYearMonth,
                endYearMonth: endYearMonth,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FixedExpensesTable, FixedExpenseRow>(table),
                  $$FixedExpensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoryId = false, fixedExpenseEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (fixedExpenseEntriesRefs) db.fixedExpenseEntries,
                  ],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$FixedExpensesTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$FixedExpensesTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (fixedExpenseEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          FixedExpenseRow,
                          $FixedExpensesTable,
                          FixedExpenseEntryRow,
                          $FixedExpenseEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FixedExpensesTableReferences
                              ._fixedExpenseEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FixedExpensesTableReferences(
                                db,
                                table,
                                p0,
                              ).fixedExpenseEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'fixed_expense_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FixedExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FixedExpensesTable,
      FixedExpenseRow,
      $$FixedExpensesTableFilterComposer,
      $$FixedExpensesTableOrderingComposer,
      $$FixedExpensesTableAnnotationComposer,
      $$FixedExpensesTableCreateCompanionBuilder,
      $$FixedExpensesTableUpdateCompanionBuilder,
      (FixedExpenseRow, $$FixedExpensesTableReferences),
      FixedExpenseRow,
      PrefetchHooks Function({bool categoryId, bool fixedExpenseEntriesRefs})
    >;
typedef $$FixedExpenseEntriesTableCreateCompanionBuilder =
    FixedExpenseEntriesCompanion Function({
      Value<int> id,
      required int fixedExpenseId,
      required String yearMonth,
      required FixedEntryStatus status,
      Value<String?> resolvedYearMonth,
      Value<int?> transactionId,
    });
typedef $$FixedExpenseEntriesTableUpdateCompanionBuilder =
    FixedExpenseEntriesCompanion Function({
      Value<int> id,
      Value<int> fixedExpenseId,
      Value<String> yearMonth,
      Value<FixedEntryStatus> status,
      Value<String?> resolvedYearMonth,
      Value<int?> transactionId,
    });

final class $$FixedExpenseEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FixedExpenseEntriesTable,
          FixedExpenseEntryRow
        > {
  $$FixedExpenseEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FixedExpensesTable _fixedExpenseIdTable(_$AppDatabase db) =>
      db.fixedExpenses.createAlias(
        'fixed_expense_entries__fixed_expense_id__fixed_expenses__id',
      );

  $$FixedExpensesTableProcessedTableManager get fixedExpenseId {
    final $_column = $_itemColumn<int>('fixed_expense_id')!;

    final manager = $$FixedExpensesTableTableManager(
      $_db,
      $_db.fixedExpenses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fixedExpenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TransactionsTable _transactionIdTable(_$AppDatabase db) => db
      .transactions
      .createAlias('fixed_expense_entries__transaction_id__transactions__id');

  $$TransactionsTableProcessedTableManager? get transactionId {
    final $_column = $_itemColumn<int>('transaction_id');
    if ($_column == null) return null;
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transactionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FixedExpenseEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $FixedExpenseEntriesTable> {
  $$FixedExpenseEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yearMonth => $composableBuilder(
    column: $table.yearMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FixedEntryStatus, FixedEntryStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get resolvedYearMonth => $composableBuilder(
    column: $table.resolvedYearMonth,
    builder: (column) => ColumnFilters(column),
  );

  $$FixedExpensesTableFilterComposer get fixedExpenseId {
    final $$FixedExpensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fixedExpenseId,
      referencedTable: $db.fixedExpenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpensesTableFilterComposer(
            $db: $db,
            $table: $db.fixedExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionsTableFilterComposer get transactionId {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transactionId,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FixedExpenseEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FixedExpenseEntriesTable> {
  $$FixedExpenseEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yearMonth => $composableBuilder(
    column: $table.yearMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolvedYearMonth => $composableBuilder(
    column: $table.resolvedYearMonth,
    builder: (column) => ColumnOrderings(column),
  );

  $$FixedExpensesTableOrderingComposer get fixedExpenseId {
    final $$FixedExpensesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fixedExpenseId,
      referencedTable: $db.fixedExpenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpensesTableOrderingComposer(
            $db: $db,
            $table: $db.fixedExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionsTableOrderingComposer get transactionId {
    final $$TransactionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transactionId,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableOrderingComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FixedExpenseEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FixedExpenseEntriesTable> {
  $$FixedExpenseEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get yearMonth =>
      $composableBuilder(column: $table.yearMonth, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FixedEntryStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get resolvedYearMonth => $composableBuilder(
    column: $table.resolvedYearMonth,
    builder: (column) => column,
  );

  $$FixedExpensesTableAnnotationComposer get fixedExpenseId {
    final $$FixedExpensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fixedExpenseId,
      referencedTable: $db.fixedExpenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FixedExpensesTableAnnotationComposer(
            $db: $db,
            $table: $db.fixedExpenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionsTableAnnotationComposer get transactionId {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transactionId,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FixedExpenseEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FixedExpenseEntriesTable,
          FixedExpenseEntryRow,
          $$FixedExpenseEntriesTableFilterComposer,
          $$FixedExpenseEntriesTableOrderingComposer,
          $$FixedExpenseEntriesTableAnnotationComposer,
          $$FixedExpenseEntriesTableCreateCompanionBuilder,
          $$FixedExpenseEntriesTableUpdateCompanionBuilder,
          (FixedExpenseEntryRow, $$FixedExpenseEntriesTableReferences),
          FixedExpenseEntryRow,
          PrefetchHooks Function({bool fixedExpenseId, bool transactionId})
        > {
  $$FixedExpenseEntriesTableTableManager(
    _$AppDatabase db,
    $FixedExpenseEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FixedExpenseEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FixedExpenseEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FixedExpenseEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> fixedExpenseId = const Value.absent(),
                Value<String> yearMonth = const Value.absent(),
                Value<FixedEntryStatus> status = const Value.absent(),
                Value<String?> resolvedYearMonth = const Value.absent(),
                Value<int?> transactionId = const Value.absent(),
              }) => FixedExpenseEntriesCompanion(
                id: id,
                fixedExpenseId: fixedExpenseId,
                yearMonth: yearMonth,
                status: status,
                resolvedYearMonth: resolvedYearMonth,
                transactionId: transactionId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int fixedExpenseId,
                required String yearMonth,
                required FixedEntryStatus status,
                Value<String?> resolvedYearMonth = const Value.absent(),
                Value<int?> transactionId = const Value.absent(),
              }) => FixedExpenseEntriesCompanion.insert(
                id: id,
                fixedExpenseId: fixedExpenseId,
                yearMonth: yearMonth,
                status: status,
                resolvedYearMonth: resolvedYearMonth,
                transactionId: transactionId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FixedExpenseEntriesTable, FixedExpenseEntryRow>(
                    table,
                  ),
                  $$FixedExpenseEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({fixedExpenseId = false, transactionId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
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
                          dynamic
                        >
                      >(state) {
                        if (fixedExpenseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.fixedExpenseId,
                            referencedTable:
                                $$FixedExpenseEntriesTableReferences
                                    ._fixedExpenseIdTable(db),
                            referencedColumn:
                                $$FixedExpenseEntriesTableReferences
                                    ._fixedExpenseIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (transactionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.transactionId,
                            referencedTable:
                                $$FixedExpenseEntriesTableReferences
                                    ._transactionIdTable(db),
                            referencedColumn:
                                $$FixedExpenseEntriesTableReferences
                                    ._transactionIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$FixedExpenseEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FixedExpenseEntriesTable,
      FixedExpenseEntryRow,
      $$FixedExpenseEntriesTableFilterComposer,
      $$FixedExpenseEntriesTableOrderingComposer,
      $$FixedExpenseEntriesTableAnnotationComposer,
      $$FixedExpenseEntriesTableCreateCompanionBuilder,
      $$FixedExpenseEntriesTableUpdateCompanionBuilder,
      (FixedExpenseEntryRow, $$FixedExpenseEntriesTableReferences),
      FixedExpenseEntryRow,
      PrefetchHooks Function({bool fixedExpenseId, bool transactionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$SyncBatchesTableTableManager get syncBatches =>
      $$SyncBatchesTableTableManager(_db, _db.syncBatches);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$FixedExpensesTableTableManager get fixedExpenses =>
      $$FixedExpensesTableTableManager(_db, _db.fixedExpenses);
  $$FixedExpenseEntriesTableTableManager get fixedExpenseEntries =>
      $$FixedExpenseEntriesTableTableManager(_db, _db.fixedExpenseEntries);
}
