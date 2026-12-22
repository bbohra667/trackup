// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('USD'),
  );
  static const VerificationMeta _currentPriceMeta = const VerificationMeta(
    'currentPrice',
  );
  @override
  late final GeneratedColumn<double> currentPrice = GeneratedColumn<double>(
    'currentPrice',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetPriceMeta = const VerificationMeta(
    'targetPrice',
  );
  @override
  late final GeneratedColumn<double> targetPrice = GeneratedColumn<double>(
    'targetPrice',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastCheckedMeta = const VerificationMeta(
    'lastChecked',
  );
  @override
  late final GeneratedColumn<int> lastChecked = GeneratedColumn<int>(
    'lastChecked',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'isActive',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("isActive" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyOnDecreaseMeta = const VerificationMeta(
    'notifyOnDecrease',
  );
  @override
  late final GeneratedColumn<bool> notifyOnDecrease = GeneratedColumn<bool>(
    'notifyOnDecrease',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifyOnDecrease" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyOnIncreaseMeta = const VerificationMeta(
    'notifyOnIncrease',
  );
  @override
  late final GeneratedColumn<bool> notifyOnIncrease = GeneratedColumn<bool>(
    'notifyOnIncrease',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifyOnIncrease" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notifyOnSignificantChangeMeta =
      const VerificationMeta('notifyOnSignificantChange');
  @override
  late final GeneratedColumn<bool> notifyOnSignificantChange =
      GeneratedColumn<bool>(
        'notifyOnSignificantChange',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notifyOnSignificantChange" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _significantChangePercentMeta =
      const VerificationMeta('significantChangePercent');
  @override
  late final GeneratedColumn<int> significantChangePercent =
      GeneratedColumn<int>(
        'significantChangePercent',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(5),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'createdAt',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notifyOnTargetHitMeta = const VerificationMeta(
    'notifyOnTargetHit',
  );
  @override
  late final GeneratedColumn<bool> notifyOnTargetHit = GeneratedColumn<bool>(
    'notifyOnTargetHit',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifyOnTargetHit" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sortOrder',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _priceExtractionConfigJsonMeta =
      const VerificationMeta('priceExtractionConfigJson');
  @override
  late final GeneratedColumn<String> priceExtractionConfigJson =
      GeneratedColumn<String>(
        'priceExtractionConfig',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'imageUrl',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'isDeleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("isDeleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deletedAt',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isOutOfStockMeta = const VerificationMeta(
    'isOutOfStock',
  );
  @override
  late final GeneratedColumn<bool> isOutOfStock = GeneratedColumn<bool>(
    'isOutOfStock',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("isOutOfStock" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _outOfStockSinceMeta = const VerificationMeta(
    'outOfStockSince',
  );
  @override
  late final GeneratedColumn<int> outOfStockSince = GeneratedColumn<int>(
    'outOfStockSince',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingPriceMeta = const VerificationMeta(
    'pendingPrice',
  );
  @override
  late final GeneratedColumn<double> pendingPrice = GeneratedColumn<double>(
    'pendingPrice',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingPriceTimestampMeta =
      const VerificationMeta('pendingPriceTimestamp');
  @override
  late final GeneratedColumn<int> pendingPriceTimestamp = GeneratedColumn<int>(
    'pendingPriceTimestamp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reanchorFailureCountMeta =
      const VerificationMeta('reanchorFailureCount');
  @override
  late final GeneratedColumn<int> reanchorFailureCount = GeneratedColumn<int>(
    'reanchorFailureCount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastReanchorTimestampMeta =
      const VerificationMeta('lastReanchorTimestamp');
  @override
  late final GeneratedColumn<int> lastReanchorTimestamp = GeneratedColumn<int>(
    'lastReanchorTimestamp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _failureReasonMeta = const VerificationMeta(
    'failureReason',
  );
  @override
  late final GeneratedColumn<String> failureReason = GeneratedColumn<String>(
    'failureReason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pauseReasonMeta = const VerificationMeta(
    'pauseReason',
  );
  @override
  late final GeneratedColumn<String> pauseReason = GeneratedColumn<String>(
    'pauseReason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextCheckAtMeta = const VerificationMeta(
    'nextCheckAt',
  );
  @override
  late final GeneratedColumn<int> nextCheckAt = GeneratedColumn<int>(
    'nextCheckAt',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastCheckStartedAtMeta =
      const VerificationMeta('lastCheckStartedAt');
  @override
  late final GeneratedColumn<int> lastCheckStartedAt = GeneratedColumn<int>(
    'lastCheckStartedAt',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferredFetchModeMeta =
      const VerificationMeta('preferredFetchMode');
  @override
  late final GeneratedColumn<String> preferredFetchMode =
      GeneratedColumn<String>(
        'preferredFetchMode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('auto'),
      );
  static const VerificationMeta _trackingModeMeta = const VerificationMeta(
    'trackingMode',
  );
  @override
  late final GeneratedColumn<String> trackingMode = GeneratedColumn<String>(
    'trackingMode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('price'),
  );
  static const VerificationMeta _visualConfigJsonMeta = const VerificationMeta(
    'visualConfigJson',
  );
  @override
  late final GeneratedColumn<String> visualConfigJson = GeneratedColumn<String>(
    'visualConfigJson',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _visualDiffThresholdMeta =
      const VerificationMeta('visualDiffThreshold');
  @override
  late final GeneratedColumn<int> visualDiffThreshold = GeneratedColumn<int>(
    'visualDiffThreshold',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _lastVisualDiffPercentMeta =
      const VerificationMeta('lastVisualDiffPercent');
  @override
  late final GeneratedColumn<double> lastVisualDiffPercent =
      GeneratedColumn<double>(
        'lastVisualDiffPercent',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isHighPriorityMeta = const VerificationMeta(
    'isHighPriority',
  );
  @override
  late final GeneratedColumn<bool> isHighPriority = GeneratedColumn<bool>(
    'isHighPriority',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("isHighPriority" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    url,
    currency,
    currentPrice,
    targetPrice,
    lastChecked,
    isActive,
    notifyOnDecrease,
    notifyOnIncrease,
    notifyOnSignificantChange,
    significantChangePercent,
    createdAt,
    notes,
    notifyOnTargetHit,
    sortOrder,
    priceExtractionConfigJson,
    imageUrl,
    isDeleted,
    deletedAt,
    isOutOfStock,
    outOfStockSince,
    pendingPrice,
    pendingPriceTimestamp,
    reanchorFailureCount,
    lastReanchorTimestamp,
    failureReason,
    pauseReason,
    nextCheckAt,
    lastCheckStartedAt,
    preferredFetchMode,
    trackingMode,
    visualConfigJson,
    visualDiffThreshold,
    lastVisualDiffPercent,
    isHighPriority,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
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
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('currentPrice')) {
      context.handle(
        _currentPriceMeta,
        currentPrice.isAcceptableOrUnknown(
          data['currentPrice']!,
          _currentPriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentPriceMeta);
    }
    if (data.containsKey('targetPrice')) {
      context.handle(
        _targetPriceMeta,
        targetPrice.isAcceptableOrUnknown(
          data['targetPrice']!,
          _targetPriceMeta,
        ),
      );
    }
    if (data.containsKey('lastChecked')) {
      context.handle(
        _lastCheckedMeta,
        lastChecked.isAcceptableOrUnknown(
          data['lastChecked']!,
          _lastCheckedMeta,
        ),
      );
    }
    if (data.containsKey('isActive')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['isActive']!, _isActiveMeta),
      );
    }
    if (data.containsKey('notifyOnDecrease')) {
      context.handle(
        _notifyOnDecreaseMeta,
        notifyOnDecrease.isAcceptableOrUnknown(
          data['notifyOnDecrease']!,
          _notifyOnDecreaseMeta,
        ),
      );
    }
    if (data.containsKey('notifyOnIncrease')) {
      context.handle(
        _notifyOnIncreaseMeta,
        notifyOnIncrease.isAcceptableOrUnknown(
          data['notifyOnIncrease']!,
          _notifyOnIncreaseMeta,
        ),
      );
    }
    if (data.containsKey('notifyOnSignificantChange')) {
      context.handle(
        _notifyOnSignificantChangeMeta,
        notifyOnSignificantChange.isAcceptableOrUnknown(
          data['notifyOnSignificantChange']!,
          _notifyOnSignificantChangeMeta,
        ),
      );
    }
    if (data.containsKey('significantChangePercent')) {
      context.handle(
        _significantChangePercentMeta,
        significantChangePercent.isAcceptableOrUnknown(
          data['significantChangePercent']!,
          _significantChangePercentMeta,
        ),
      );
    }
    if (data.containsKey('createdAt')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['createdAt']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('notifyOnTargetHit')) {
      context.handle(
        _notifyOnTargetHitMeta,
        notifyOnTargetHit.isAcceptableOrUnknown(
          data['notifyOnTargetHit']!,
          _notifyOnTargetHitMeta,
        ),
      );
    }
    if (data.containsKey('sortOrder')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sortOrder']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('priceExtractionConfig')) {
      context.handle(
        _priceExtractionConfigJsonMeta,
        priceExtractionConfigJson.isAcceptableOrUnknown(
          data['priceExtractionConfig']!,
          _priceExtractionConfigJsonMeta,
        ),
      );
    }
    if (data.containsKey('imageUrl')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['imageUrl']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('isDeleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['isDeleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deletedAt')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deletedAt']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('isOutOfStock')) {
      context.handle(
        _isOutOfStockMeta,
        isOutOfStock.isAcceptableOrUnknown(
          data['isOutOfStock']!,
          _isOutOfStockMeta,
        ),
      );
    }
    if (data.containsKey('outOfStockSince')) {
      context.handle(
        _outOfStockSinceMeta,
        outOfStockSince.isAcceptableOrUnknown(
          data['outOfStockSince']!,
          _outOfStockSinceMeta,
        ),
      );
    }
    if (data.containsKey('pendingPrice')) {
      context.handle(
        _pendingPriceMeta,
        pendingPrice.isAcceptableOrUnknown(
          data['pendingPrice']!,
          _pendingPriceMeta,
        ),
      );
    }
    if (data.containsKey('pendingPriceTimestamp')) {
      context.handle(
        _pendingPriceTimestampMeta,
        pendingPriceTimestamp.isAcceptableOrUnknown(
          data['pendingPriceTimestamp']!,
          _pendingPriceTimestampMeta,
        ),
      );
    }
    if (data.containsKey('reanchorFailureCount')) {
      context.handle(
        _reanchorFailureCountMeta,
        reanchorFailureCount.isAcceptableOrUnknown(
          data['reanchorFailureCount']!,
          _reanchorFailureCountMeta,
        ),
      );
    }
    if (data.containsKey('lastReanchorTimestamp')) {
      context.handle(
        _lastReanchorTimestampMeta,
        lastReanchorTimestamp.isAcceptableOrUnknown(
          data['lastReanchorTimestamp']!,
          _lastReanchorTimestampMeta,
        ),
      );
    }
    if (data.containsKey('failureReason')) {
      context.handle(
        _failureReasonMeta,
        failureReason.isAcceptableOrUnknown(
          data['failureReason']!,
          _failureReasonMeta,
        ),
      );
    }
    if (data.containsKey('pauseReason')) {
      context.handle(
        _pauseReasonMeta,
        pauseReason.isAcceptableOrUnknown(
          data['pauseReason']!,
          _pauseReasonMeta,
        ),
      );
    }
    if (data.containsKey('nextCheckAt')) {
      context.handle(
        _nextCheckAtMeta,
        nextCheckAt.isAcceptableOrUnknown(
          data['nextCheckAt']!,
          _nextCheckAtMeta,
        ),
      );
    }
    if (data.containsKey('lastCheckStartedAt')) {
      context.handle(
        _lastCheckStartedAtMeta,
        lastCheckStartedAt.isAcceptableOrUnknown(
          data['lastCheckStartedAt']!,
          _lastCheckStartedAtMeta,
        ),
      );
    }
    if (data.containsKey('preferredFetchMode')) {
      context.handle(
        _preferredFetchModeMeta,
        preferredFetchMode.isAcceptableOrUnknown(
          data['preferredFetchMode']!,
          _preferredFetchModeMeta,
        ),
      );
    }
    if (data.containsKey('trackingMode')) {
      context.handle(
        _trackingModeMeta,
        trackingMode.isAcceptableOrUnknown(
          data['trackingMode']!,
          _trackingModeMeta,
        ),
      );
    }
    if (data.containsKey('visualConfigJson')) {
      context.handle(
        _visualConfigJsonMeta,
        visualConfigJson.isAcceptableOrUnknown(
          data['visualConfigJson']!,
          _visualConfigJsonMeta,
        ),
      );
    }
    if (data.containsKey('visualDiffThreshold')) {
      context.handle(
        _visualDiffThresholdMeta,
        visualDiffThreshold.isAcceptableOrUnknown(
          data['visualDiffThreshold']!,
          _visualDiffThresholdMeta,
        ),
      );
    }
    if (data.containsKey('lastVisualDiffPercent')) {
      context.handle(
        _lastVisualDiffPercentMeta,
        lastVisualDiffPercent.isAcceptableOrUnknown(
          data['lastVisualDiffPercent']!,
          _lastVisualDiffPercentMeta,
        ),
      );
    }
    if (data.containsKey('isHighPriority')) {
      context.handle(
        _isHighPriorityMeta,
        isHighPriority.isAcceptableOrUnknown(
          data['isHighPriority']!,
          _isHighPriorityMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      currentPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}currentPrice'],
      )!,
      targetPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}targetPrice'],
      ),
      lastChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lastChecked'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isActive'],
      )!,
      notifyOnDecrease: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifyOnDecrease'],
      )!,
      notifyOnIncrease: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifyOnIncrease'],
      )!,
      notifyOnSignificantChange: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifyOnSignificantChange'],
      )!,
      significantChangePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}significantChangePercent'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}createdAt'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      notifyOnTargetHit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifyOnTargetHit'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sortOrder'],
      )!,
      priceExtractionConfigJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priceExtractionConfig'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imageUrl'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isDeleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deletedAt'],
      ),
      isOutOfStock: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isOutOfStock'],
      )!,
      outOfStockSince: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}outOfStockSince'],
      ),
      pendingPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pendingPrice'],
      ),
      pendingPriceTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendingPriceTimestamp'],
      ),
      reanchorFailureCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reanchorFailureCount'],
      )!,
      lastReanchorTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lastReanchorTimestamp'],
      ),
      failureReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failureReason'],
      ),
      pauseReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pauseReason'],
      ),
      nextCheckAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nextCheckAt'],
      ),
      lastCheckStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lastCheckStartedAt'],
      ),
      preferredFetchMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferredFetchMode'],
      )!,
      trackingMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trackingMode'],
      )!,
      visualConfigJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visualConfigJson'],
      ),
      visualDiffThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}visualDiffThreshold'],
      )!,
      lastVisualDiffPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lastVisualDiffPercent'],
      ),
      isHighPriority: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isHighPriority'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String name;
  final String url;
  final String currency;
  final double currentPrice;
  final double? targetPrice;
  final int? lastChecked;
  final bool isActive;
  final bool notifyOnDecrease;
  final bool notifyOnIncrease;
  final bool notifyOnSignificantChange;
  final int significantChangePercent;
  final int createdAt;
  final String notes;
  final bool notifyOnTargetHit;
  final int sortOrder;
  final String? priceExtractionConfigJson;
  final String? imageUrl;
  final bool isDeleted;
  final int? deletedAt;
  final bool isOutOfStock;
  final int? outOfStockSince;
  final double? pendingPrice;
  final int? pendingPriceTimestamp;
  final int reanchorFailureCount;
  final int? lastReanchorTimestamp;
  final String? failureReason;
  final String? pauseReason;
  final int? nextCheckAt;
  final int? lastCheckStartedAt;
  final String preferredFetchMode;
  final String trackingMode;
  final String? visualConfigJson;
  final int visualDiffThreshold;
  final double? lastVisualDiffPercent;
  final bool isHighPriority;
  const Product({
    required this.id,
    required this.name,
    required this.url,
    required this.currency,
    required this.currentPrice,
    this.targetPrice,
    this.lastChecked,
    required this.isActive,
    required this.notifyOnDecrease,
    required this.notifyOnIncrease,
    required this.notifyOnSignificantChange,
    required this.significantChangePercent,
    required this.createdAt,
    required this.notes,
    required this.notifyOnTargetHit,
    required this.sortOrder,
    this.priceExtractionConfigJson,
    this.imageUrl,
    required this.isDeleted,
    this.deletedAt,
    required this.isOutOfStock,
    this.outOfStockSince,
    this.pendingPrice,
    this.pendingPriceTimestamp,
    required this.reanchorFailureCount,
    this.lastReanchorTimestamp,
    this.failureReason,
    this.pauseReason,
    this.nextCheckAt,
    this.lastCheckStartedAt,
    required this.preferredFetchMode,
    required this.trackingMode,
    this.visualConfigJson,
    required this.visualDiffThreshold,
    this.lastVisualDiffPercent,
    required this.isHighPriority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['url'] = Variable<String>(url);
    map['currency'] = Variable<String>(currency);
    map['currentPrice'] = Variable<double>(currentPrice);
    if (!nullToAbsent || targetPrice != null) {
      map['targetPrice'] = Variable<double>(targetPrice);
    }
    if (!nullToAbsent || lastChecked != null) {
      map['lastChecked'] = Variable<int>(lastChecked);
    }
    map['isActive'] = Variable<bool>(isActive);
    map['notifyOnDecrease'] = Variable<bool>(notifyOnDecrease);
    map['notifyOnIncrease'] = Variable<bool>(notifyOnIncrease);
    map['notifyOnSignificantChange'] = Variable<bool>(
      notifyOnSignificantChange,
    );
    map['significantChangePercent'] = Variable<int>(significantChangePercent);
    map['createdAt'] = Variable<int>(createdAt);
    map['notes'] = Variable<String>(notes);
    map['notifyOnTargetHit'] = Variable<bool>(notifyOnTargetHit);
    map['sortOrder'] = Variable<int>(sortOrder);
    if (!nullToAbsent || priceExtractionConfigJson != null) {
      map['priceExtractionConfig'] = Variable<String>(
        priceExtractionConfigJson,
      );
    }
    if (!nullToAbsent || imageUrl != null) {
      map['imageUrl'] = Variable<String>(imageUrl);
    }
    map['isDeleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deletedAt'] = Variable<int>(deletedAt);
    }
    map['isOutOfStock'] = Variable<bool>(isOutOfStock);
    if (!nullToAbsent || outOfStockSince != null) {
      map['outOfStockSince'] = Variable<int>(outOfStockSince);
    }
    if (!nullToAbsent || pendingPrice != null) {
      map['pendingPrice'] = Variable<double>(pendingPrice);
    }
    if (!nullToAbsent || pendingPriceTimestamp != null) {
      map['pendingPriceTimestamp'] = Variable<int>(pendingPriceTimestamp);
    }
    map['reanchorFailureCount'] = Variable<int>(reanchorFailureCount);
    if (!nullToAbsent || lastReanchorTimestamp != null) {
      map['lastReanchorTimestamp'] = Variable<int>(lastReanchorTimestamp);
    }
    if (!nullToAbsent || failureReason != null) {
      map['failureReason'] = Variable<String>(failureReason);
    }
    if (!nullToAbsent || pauseReason != null) {
      map['pauseReason'] = Variable<String>(pauseReason);
    }
    if (!nullToAbsent || nextCheckAt != null) {
      map['nextCheckAt'] = Variable<int>(nextCheckAt);
    }
    if (!nullToAbsent || lastCheckStartedAt != null) {
      map['lastCheckStartedAt'] = Variable<int>(lastCheckStartedAt);
    }
    map['preferredFetchMode'] = Variable<String>(preferredFetchMode);
    map['trackingMode'] = Variable<String>(trackingMode);
    if (!nullToAbsent || visualConfigJson != null) {
      map['visualConfigJson'] = Variable<String>(visualConfigJson);
    }
    map['visualDiffThreshold'] = Variable<int>(visualDiffThreshold);
    if (!nullToAbsent || lastVisualDiffPercent != null) {
      map['lastVisualDiffPercent'] = Variable<double>(lastVisualDiffPercent);
    }
    map['isHighPriority'] = Variable<bool>(isHighPriority);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      url: Value(url),
      currency: Value(currency),
      currentPrice: Value(currentPrice),
      targetPrice: targetPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPrice),
      lastChecked: lastChecked == null && nullToAbsent
          ? const Value.absent()
          : Value(lastChecked),
      isActive: Value(isActive),
      notifyOnDecrease: Value(notifyOnDecrease),
      notifyOnIncrease: Value(notifyOnIncrease),
      notifyOnSignificantChange: Value(notifyOnSignificantChange),
      significantChangePercent: Value(significantChangePercent),
      createdAt: Value(createdAt),
      notes: Value(notes),
      notifyOnTargetHit: Value(notifyOnTargetHit),
      sortOrder: Value(sortOrder),
      priceExtractionConfigJson:
          priceExtractionConfigJson == null && nullToAbsent
          ? const Value.absent()
          : Value(priceExtractionConfigJson),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      isOutOfStock: Value(isOutOfStock),
      outOfStockSince: outOfStockSince == null && nullToAbsent
          ? const Value.absent()
          : Value(outOfStockSince),
      pendingPrice: pendingPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(pendingPrice),
      pendingPriceTimestamp: pendingPriceTimestamp == null && nullToAbsent
          ? const Value.absent()
          : Value(pendingPriceTimestamp),
      reanchorFailureCount: Value(reanchorFailureCount),
      lastReanchorTimestamp: lastReanchorTimestamp == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReanchorTimestamp),
      failureReason: failureReason == null && nullToAbsent
          ? const Value.absent()
          : Value(failureReason),
      pauseReason: pauseReason == null && nullToAbsent
          ? const Value.absent()
          : Value(pauseReason),
      nextCheckAt: nextCheckAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextCheckAt),
      lastCheckStartedAt: lastCheckStartedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckStartedAt),
      preferredFetchMode: Value(preferredFetchMode),
      trackingMode: Value(trackingMode),
      visualConfigJson: visualConfigJson == null && nullToAbsent
          ? const Value.absent()
          : Value(visualConfigJson),
      visualDiffThreshold: Value(visualDiffThreshold),
      lastVisualDiffPercent: lastVisualDiffPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(lastVisualDiffPercent),
      isHighPriority: Value(isHighPriority),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      url: serializer.fromJson<String>(json['url']),
      currency: serializer.fromJson<String>(json['currency']),
      currentPrice: serializer.fromJson<double>(json['currentPrice']),
      targetPrice: serializer.fromJson<double?>(json['targetPrice']),
      lastChecked: serializer.fromJson<int?>(json['lastChecked']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      notifyOnDecrease: serializer.fromJson<bool>(json['notifyOnDecrease']),
      notifyOnIncrease: serializer.fromJson<bool>(json['notifyOnIncrease']),
      notifyOnSignificantChange: serializer.fromJson<bool>(
        json['notifyOnSignificantChange'],
      ),
      significantChangePercent: serializer.fromJson<int>(
        json['significantChangePercent'],
      ),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      notes: serializer.fromJson<String>(json['notes']),
      notifyOnTargetHit: serializer.fromJson<bool>(json['notifyOnTargetHit']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      priceExtractionConfigJson: serializer.fromJson<String?>(
        json['priceExtractionConfigJson'],
      ),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      isOutOfStock: serializer.fromJson<bool>(json['isOutOfStock']),
      outOfStockSince: serializer.fromJson<int?>(json['outOfStockSince']),
      pendingPrice: serializer.fromJson<double?>(json['pendingPrice']),
      pendingPriceTimestamp: serializer.fromJson<int?>(
        json['pendingPriceTimestamp'],
      ),
      reanchorFailureCount: serializer.fromJson<int>(
        json['reanchorFailureCount'],
      ),
      lastReanchorTimestamp: serializer.fromJson<int?>(
        json['lastReanchorTimestamp'],
      ),
      failureReason: serializer.fromJson<String?>(json['failureReason']),
      pauseReason: serializer.fromJson<String?>(json['pauseReason']),
      nextCheckAt: serializer.fromJson<int?>(json['nextCheckAt']),
      lastCheckStartedAt: serializer.fromJson<int?>(json['lastCheckStartedAt']),
      preferredFetchMode: serializer.fromJson<String>(
        json['preferredFetchMode'],
      ),
      trackingMode: serializer.fromJson<String>(json['trackingMode']),
      visualConfigJson: serializer.fromJson<String?>(json['visualConfigJson']),
      visualDiffThreshold: serializer.fromJson<int>(
        json['visualDiffThreshold'],
      ),
      lastVisualDiffPercent: serializer.fromJson<double?>(
        json['lastVisualDiffPercent'],
      ),
      isHighPriority: serializer.fromJson<bool>(json['isHighPriority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'url': serializer.toJson<String>(url),
      'currency': serializer.toJson<String>(currency),
      'currentPrice': serializer.toJson<double>(currentPrice),
      'targetPrice': serializer.toJson<double?>(targetPrice),
      'lastChecked': serializer.toJson<int?>(lastChecked),
      'isActive': serializer.toJson<bool>(isActive),
      'notifyOnDecrease': serializer.toJson<bool>(notifyOnDecrease),
      'notifyOnIncrease': serializer.toJson<bool>(notifyOnIncrease),
      'notifyOnSignificantChange': serializer.toJson<bool>(
        notifyOnSignificantChange,
      ),
      'significantChangePercent': serializer.toJson<int>(
        significantChangePercent,
      ),
      'createdAt': serializer.toJson<int>(createdAt),
      'notes': serializer.toJson<String>(notes),
      'notifyOnTargetHit': serializer.toJson<bool>(notifyOnTargetHit),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'priceExtractionConfigJson': serializer.toJson<String?>(
        priceExtractionConfigJson,
      ),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'isOutOfStock': serializer.toJson<bool>(isOutOfStock),
      'outOfStockSince': serializer.toJson<int?>(outOfStockSince),
      'pendingPrice': serializer.toJson<double?>(pendingPrice),
      'pendingPriceTimestamp': serializer.toJson<int?>(pendingPriceTimestamp),
      'reanchorFailureCount': serializer.toJson<int>(reanchorFailureCount),
      'lastReanchorTimestamp': serializer.toJson<int?>(lastReanchorTimestamp),
      'failureReason': serializer.toJson<String?>(failureReason),
      'pauseReason': serializer.toJson<String?>(pauseReason),
      'nextCheckAt': serializer.toJson<int?>(nextCheckAt),
      'lastCheckStartedAt': serializer.toJson<int?>(lastCheckStartedAt),
      'preferredFetchMode': serializer.toJson<String>(preferredFetchMode),
      'trackingMode': serializer.toJson<String>(trackingMode),
      'visualConfigJson': serializer.toJson<String?>(visualConfigJson),
      'visualDiffThreshold': serializer.toJson<int>(visualDiffThreshold),
      'lastVisualDiffPercent': serializer.toJson<double?>(
        lastVisualDiffPercent,
      ),
      'isHighPriority': serializer.toJson<bool>(isHighPriority),
    };
  }

  Product copyWith({
    int? id,
    String? name,
    String? url,
    String? currency,
    double? currentPrice,
    Value<double?> targetPrice = const Value.absent(),
    Value<int?> lastChecked = const Value.absent(),
    bool? isActive,
    bool? notifyOnDecrease,
    bool? notifyOnIncrease,
    bool? notifyOnSignificantChange,
    int? significantChangePercent,
    int? createdAt,
    String? notes,
    bool? notifyOnTargetHit,
    int? sortOrder,
    Value<String?> priceExtractionConfigJson = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    bool? isDeleted,
    Value<int?> deletedAt = const Value.absent(),
    bool? isOutOfStock,
    Value<int?> outOfStockSince = const Value.absent(),
    Value<double?> pendingPrice = const Value.absent(),
    Value<int?> pendingPriceTimestamp = const Value.absent(),
    int? reanchorFailureCount,
    Value<int?> lastReanchorTimestamp = const Value.absent(),
    Value<String?> failureReason = const Value.absent(),
    Value<String?> pauseReason = const Value.absent(),
    Value<int?> nextCheckAt = const Value.absent(),
    Value<int?> lastCheckStartedAt = const Value.absent(),
    String? preferredFetchMode,
    String? trackingMode,
    Value<String?> visualConfigJson = const Value.absent(),
    int? visualDiffThreshold,
    Value<double?> lastVisualDiffPercent = const Value.absent(),
    bool? isHighPriority,
  }) => Product(
    id: id ?? this.id,
    name: name ?? this.name,
    url: url ?? this.url,
    currency: currency ?? this.currency,
    currentPrice: currentPrice ?? this.currentPrice,
    targetPrice: targetPrice.present ? targetPrice.value : this.targetPrice,
    lastChecked: lastChecked.present ? lastChecked.value : this.lastChecked,
    isActive: isActive ?? this.isActive,
    notifyOnDecrease: notifyOnDecrease ?? this.notifyOnDecrease,
    notifyOnIncrease: notifyOnIncrease ?? this.notifyOnIncrease,
    notifyOnSignificantChange:
        notifyOnSignificantChange ?? this.notifyOnSignificantChange,
    significantChangePercent:
        significantChangePercent ?? this.significantChangePercent,
    createdAt: createdAt ?? this.createdAt,
    notes: notes ?? this.notes,
    notifyOnTargetHit: notifyOnTargetHit ?? this.notifyOnTargetHit,
    sortOrder: sortOrder ?? this.sortOrder,
    priceExtractionConfigJson: priceExtractionConfigJson.present
        ? priceExtractionConfigJson.value
        : this.priceExtractionConfigJson,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    isOutOfStock: isOutOfStock ?? this.isOutOfStock,
    outOfStockSince: outOfStockSince.present
        ? outOfStockSince.value
        : this.outOfStockSince,
    pendingPrice: pendingPrice.present ? pendingPrice.value : this.pendingPrice,
    pendingPriceTimestamp: pendingPriceTimestamp.present
        ? pendingPriceTimestamp.value
        : this.pendingPriceTimestamp,
    reanchorFailureCount: reanchorFailureCount ?? this.reanchorFailureCount,
    lastReanchorTimestamp: lastReanchorTimestamp.present
        ? lastReanchorTimestamp.value
        : this.lastReanchorTimestamp,
    failureReason: failureReason.present
        ? failureReason.value
        : this.failureReason,
    pauseReason: pauseReason.present ? pauseReason.value : this.pauseReason,
    nextCheckAt: nextCheckAt.present ? nextCheckAt.value : this.nextCheckAt,
    lastCheckStartedAt: lastCheckStartedAt.present
        ? lastCheckStartedAt.value
        : this.lastCheckStartedAt,
    preferredFetchMode: preferredFetchMode ?? this.preferredFetchMode,
    trackingMode: trackingMode ?? this.trackingMode,
    visualConfigJson: visualConfigJson.present
        ? visualConfigJson.value
        : this.visualConfigJson,
    visualDiffThreshold: visualDiffThreshold ?? this.visualDiffThreshold,
    lastVisualDiffPercent: lastVisualDiffPercent.present
        ? lastVisualDiffPercent.value
        : this.lastVisualDiffPercent,
    isHighPriority: isHighPriority ?? this.isHighPriority,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      url: data.url.present ? data.url.value : this.url,
      currency: data.currency.present ? data.currency.value : this.currency,
      currentPrice: data.currentPrice.present
          ? data.currentPrice.value
          : this.currentPrice,
      targetPrice: data.targetPrice.present
          ? data.targetPrice.value
          : this.targetPrice,
      lastChecked: data.lastChecked.present
          ? data.lastChecked.value
          : this.lastChecked,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      notifyOnDecrease: data.notifyOnDecrease.present
          ? data.notifyOnDecrease.value
          : this.notifyOnDecrease,
      notifyOnIncrease: data.notifyOnIncrease.present
          ? data.notifyOnIncrease.value
          : this.notifyOnIncrease,
      notifyOnSignificantChange: data.notifyOnSignificantChange.present
          ? data.notifyOnSignificantChange.value
          : this.notifyOnSignificantChange,
      significantChangePercent: data.significantChangePercent.present
          ? data.significantChangePercent.value
          : this.significantChangePercent,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      notifyOnTargetHit: data.notifyOnTargetHit.present
          ? data.notifyOnTargetHit.value
          : this.notifyOnTargetHit,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      priceExtractionConfigJson: data.priceExtractionConfigJson.present
          ? data.priceExtractionConfigJson.value
          : this.priceExtractionConfigJson,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      isOutOfStock: data.isOutOfStock.present
          ? data.isOutOfStock.value
          : this.isOutOfStock,
      outOfStockSince: data.outOfStockSince.present
          ? data.outOfStockSince.value
          : this.outOfStockSince,
      pendingPrice: data.pendingPrice.present
          ? data.pendingPrice.value
          : this.pendingPrice,
      pendingPriceTimestamp: data.pendingPriceTimestamp.present
          ? data.pendingPriceTimestamp.value
          : this.pendingPriceTimestamp,
      reanchorFailureCount: data.reanchorFailureCount.present
          ? data.reanchorFailureCount.value
          : this.reanchorFailureCount,
      lastReanchorTimestamp: data.lastReanchorTimestamp.present
          ? data.lastReanchorTimestamp.value
          : this.lastReanchorTimestamp,
      failureReason: data.failureReason.present
          ? data.failureReason.value
          : this.failureReason,
      pauseReason: data.pauseReason.present
          ? data.pauseReason.value
          : this.pauseReason,
      nextCheckAt: data.nextCheckAt.present
          ? data.nextCheckAt.value
          : this.nextCheckAt,
      lastCheckStartedAt: data.lastCheckStartedAt.present
          ? data.lastCheckStartedAt.value
          : this.lastCheckStartedAt,
      preferredFetchMode: data.preferredFetchMode.present
          ? data.preferredFetchMode.value
          : this.preferredFetchMode,
      trackingMode: data.trackingMode.present
          ? data.trackingMode.value
          : this.trackingMode,
      visualConfigJson: data.visualConfigJson.present
          ? data.visualConfigJson.value
          : this.visualConfigJson,
      visualDiffThreshold: data.visualDiffThreshold.present
          ? data.visualDiffThreshold.value
          : this.visualDiffThreshold,
      lastVisualDiffPercent: data.lastVisualDiffPercent.present
          ? data.lastVisualDiffPercent.value
          : this.lastVisualDiffPercent,
      isHighPriority: data.isHighPriority.present
          ? data.isHighPriority.value
          : this.isHighPriority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('currency: $currency, ')
          ..write('currentPrice: $currentPrice, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('lastChecked: $lastChecked, ')
          ..write('isActive: $isActive, ')
          ..write('notifyOnDecrease: $notifyOnDecrease, ')
          ..write('notifyOnIncrease: $notifyOnIncrease, ')
          ..write('notifyOnSignificantChange: $notifyOnSignificantChange, ')
          ..write('significantChangePercent: $significantChangePercent, ')
          ..write('createdAt: $createdAt, ')
          ..write('notes: $notes, ')
          ..write('notifyOnTargetHit: $notifyOnTargetHit, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('priceExtractionConfigJson: $priceExtractionConfigJson, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isOutOfStock: $isOutOfStock, ')
          ..write('outOfStockSince: $outOfStockSince, ')
          ..write('pendingPrice: $pendingPrice, ')
          ..write('pendingPriceTimestamp: $pendingPriceTimestamp, ')
          ..write('reanchorFailureCount: $reanchorFailureCount, ')
          ..write('lastReanchorTimestamp: $lastReanchorTimestamp, ')
          ..write('failureReason: $failureReason, ')
          ..write('pauseReason: $pauseReason, ')
          ..write('nextCheckAt: $nextCheckAt, ')
          ..write('lastCheckStartedAt: $lastCheckStartedAt, ')
          ..write('preferredFetchMode: $preferredFetchMode, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('visualConfigJson: $visualConfigJson, ')
          ..write('visualDiffThreshold: $visualDiffThreshold, ')
          ..write('lastVisualDiffPercent: $lastVisualDiffPercent, ')
          ..write('isHighPriority: $isHighPriority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    url,
    currency,
    currentPrice,
    targetPrice,
    lastChecked,
    isActive,
    notifyOnDecrease,
    notifyOnIncrease,
    notifyOnSignificantChange,
    significantChangePercent,
    createdAt,
    notes,
    notifyOnTargetHit,
    sortOrder,
    priceExtractionConfigJson,
    imageUrl,
    isDeleted,
    deletedAt,
    isOutOfStock,
    outOfStockSince,
    pendingPrice,
    pendingPriceTimestamp,
    reanchorFailureCount,
    lastReanchorTimestamp,
    failureReason,
    pauseReason,
    nextCheckAt,
    lastCheckStartedAt,
    preferredFetchMode,
    trackingMode,
    visualConfigJson,
    visualDiffThreshold,
    lastVisualDiffPercent,
    isHighPriority,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.name == this.name &&
          other.url == this.url &&
          other.currency == this.currency &&
          other.currentPrice == this.currentPrice &&
          other.targetPrice == this.targetPrice &&
          other.lastChecked == this.lastChecked &&
          other.isActive == this.isActive &&
          other.notifyOnDecrease == this.notifyOnDecrease &&
          other.notifyOnIncrease == this.notifyOnIncrease &&
          other.notifyOnSignificantChange == this.notifyOnSignificantChange &&
          other.significantChangePercent == this.significantChangePercent &&
          other.createdAt == this.createdAt &&
          other.notes == this.notes &&
          other.notifyOnTargetHit == this.notifyOnTargetHit &&
          other.sortOrder == this.sortOrder &&
          other.priceExtractionConfigJson == this.priceExtractionConfigJson &&
          other.imageUrl == this.imageUrl &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.isOutOfStock == this.isOutOfStock &&
          other.outOfStockSince == this.outOfStockSince &&
          other.pendingPrice == this.pendingPrice &&
          other.pendingPriceTimestamp == this.pendingPriceTimestamp &&
          other.reanchorFailureCount == this.reanchorFailureCount &&
          other.lastReanchorTimestamp == this.lastReanchorTimestamp &&
          other.failureReason == this.failureReason &&
          other.pauseReason == this.pauseReason &&
          other.nextCheckAt == this.nextCheckAt &&
          other.lastCheckStartedAt == this.lastCheckStartedAt &&
          other.preferredFetchMode == this.preferredFetchMode &&
          other.trackingMode == this.trackingMode &&
          other.visualConfigJson == this.visualConfigJson &&
          other.visualDiffThreshold == this.visualDiffThreshold &&
          other.lastVisualDiffPercent == this.lastVisualDiffPercent &&
          other.isHighPriority == this.isHighPriority);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> url;
  final Value<String> currency;
  final Value<double> currentPrice;
  final Value<double?> targetPrice;
  final Value<int?> lastChecked;
  final Value<bool> isActive;
  final Value<bool> notifyOnDecrease;
  final Value<bool> notifyOnIncrease;
  final Value<bool> notifyOnSignificantChange;
  final Value<int> significantChangePercent;
  final Value<int> createdAt;
  final Value<String> notes;
  final Value<bool> notifyOnTargetHit;
  final Value<int> sortOrder;
  final Value<String?> priceExtractionConfigJson;
  final Value<String?> imageUrl;
  final Value<bool> isDeleted;
  final Value<int?> deletedAt;
  final Value<bool> isOutOfStock;
  final Value<int?> outOfStockSince;
  final Value<double?> pendingPrice;
  final Value<int?> pendingPriceTimestamp;
  final Value<int> reanchorFailureCount;
  final Value<int?> lastReanchorTimestamp;
  final Value<String?> failureReason;
  final Value<String?> pauseReason;
  final Value<int?> nextCheckAt;
  final Value<int?> lastCheckStartedAt;
  final Value<String> preferredFetchMode;
  final Value<String> trackingMode;
  final Value<String?> visualConfigJson;
  final Value<int> visualDiffThreshold;
  final Value<double?> lastVisualDiffPercent;
  final Value<bool> isHighPriority;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.url = const Value.absent(),
    this.currency = const Value.absent(),
    this.currentPrice = const Value.absent(),
    this.targetPrice = const Value.absent(),
    this.lastChecked = const Value.absent(),
    this.isActive = const Value.absent(),
    this.notifyOnDecrease = const Value.absent(),
    this.notifyOnIncrease = const Value.absent(),
    this.notifyOnSignificantChange = const Value.absent(),
    this.significantChangePercent = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.notifyOnTargetHit = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.priceExtractionConfigJson = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isOutOfStock = const Value.absent(),
    this.outOfStockSince = const Value.absent(),
    this.pendingPrice = const Value.absent(),
    this.pendingPriceTimestamp = const Value.absent(),
    this.reanchorFailureCount = const Value.absent(),
    this.lastReanchorTimestamp = const Value.absent(),
    this.failureReason = const Value.absent(),
    this.pauseReason = const Value.absent(),
    this.nextCheckAt = const Value.absent(),
    this.lastCheckStartedAt = const Value.absent(),
    this.preferredFetchMode = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.visualConfigJson = const Value.absent(),
    this.visualDiffThreshold = const Value.absent(),
    this.lastVisualDiffPercent = const Value.absent(),
    this.isHighPriority = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String url,
    this.currency = const Value.absent(),
    required double currentPrice,
    this.targetPrice = const Value.absent(),
    this.lastChecked = const Value.absent(),
    this.isActive = const Value.absent(),
    this.notifyOnDecrease = const Value.absent(),
    this.notifyOnIncrease = const Value.absent(),
    this.notifyOnSignificantChange = const Value.absent(),
    this.significantChangePercent = const Value.absent(),
    required int createdAt,
    this.notes = const Value.absent(),
    this.notifyOnTargetHit = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.priceExtractionConfigJson = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isOutOfStock = const Value.absent(),
    this.outOfStockSince = const Value.absent(),
    this.pendingPrice = const Value.absent(),
    this.pendingPriceTimestamp = const Value.absent(),
    this.reanchorFailureCount = const Value.absent(),
    this.lastReanchorTimestamp = const Value.absent(),
    this.failureReason = const Value.absent(),
    this.pauseReason = const Value.absent(),
    this.nextCheckAt = const Value.absent(),
    this.lastCheckStartedAt = const Value.absent(),
    this.preferredFetchMode = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.visualConfigJson = const Value.absent(),
    this.visualDiffThreshold = const Value.absent(),
    this.lastVisualDiffPercent = const Value.absent(),
    this.isHighPriority = const Value.absent(),
  }) : name = Value(name),
       url = Value(url),
       currentPrice = Value(currentPrice),
       createdAt = Value(createdAt);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? url,
    Expression<String>? currency,
    Expression<double>? currentPrice,
    Expression<double>? targetPrice,
    Expression<int>? lastChecked,
    Expression<bool>? isActive,
    Expression<bool>? notifyOnDecrease,
    Expression<bool>? notifyOnIncrease,
    Expression<bool>? notifyOnSignificantChange,
    Expression<int>? significantChangePercent,
    Expression<int>? createdAt,
    Expression<String>? notes,
    Expression<bool>? notifyOnTargetHit,
    Expression<int>? sortOrder,
    Expression<String>? priceExtractionConfigJson,
    Expression<String>? imageUrl,
    Expression<bool>? isDeleted,
    Expression<int>? deletedAt,
    Expression<bool>? isOutOfStock,
    Expression<int>? outOfStockSince,
    Expression<double>? pendingPrice,
    Expression<int>? pendingPriceTimestamp,
    Expression<int>? reanchorFailureCount,
    Expression<int>? lastReanchorTimestamp,
    Expression<String>? failureReason,
    Expression<String>? pauseReason,
    Expression<int>? nextCheckAt,
    Expression<int>? lastCheckStartedAt,
    Expression<String>? preferredFetchMode,
    Expression<String>? trackingMode,
    Expression<String>? visualConfigJson,
    Expression<int>? visualDiffThreshold,
    Expression<double>? lastVisualDiffPercent,
    Expression<bool>? isHighPriority,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (url != null) 'url': url,
      if (currency != null) 'currency': currency,
      if (currentPrice != null) 'currentPrice': currentPrice,
      if (targetPrice != null) 'targetPrice': targetPrice,
      if (lastChecked != null) 'lastChecked': lastChecked,
      if (isActive != null) 'isActive': isActive,
      if (notifyOnDecrease != null) 'notifyOnDecrease': notifyOnDecrease,
      if (notifyOnIncrease != null) 'notifyOnIncrease': notifyOnIncrease,
      if (notifyOnSignificantChange != null)
        'notifyOnSignificantChange': notifyOnSignificantChange,
      if (significantChangePercent != null)
        'significantChangePercent': significantChangePercent,
      if (createdAt != null) 'createdAt': createdAt,
      if (notes != null) 'notes': notes,
      if (notifyOnTargetHit != null) 'notifyOnTargetHit': notifyOnTargetHit,
      if (sortOrder != null) 'sortOrder': sortOrder,
      if (priceExtractionConfigJson != null)
        'priceExtractionConfig': priceExtractionConfigJson,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (isDeleted != null) 'isDeleted': isDeleted,
      if (deletedAt != null) 'deletedAt': deletedAt,
      if (isOutOfStock != null) 'isOutOfStock': isOutOfStock,
      if (outOfStockSince != null) 'outOfStockSince': outOfStockSince,
      if (pendingPrice != null) 'pendingPrice': pendingPrice,
      if (pendingPriceTimestamp != null)
        'pendingPriceTimestamp': pendingPriceTimestamp,
      if (reanchorFailureCount != null)
        'reanchorFailureCount': reanchorFailureCount,
      if (lastReanchorTimestamp != null)
        'lastReanchorTimestamp': lastReanchorTimestamp,
      if (failureReason != null) 'failureReason': failureReason,
      if (pauseReason != null) 'pauseReason': pauseReason,
      if (nextCheckAt != null) 'nextCheckAt': nextCheckAt,
      if (lastCheckStartedAt != null) 'lastCheckStartedAt': lastCheckStartedAt,
      if (preferredFetchMode != null) 'preferredFetchMode': preferredFetchMode,
      if (trackingMode != null) 'trackingMode': trackingMode,
      if (visualConfigJson != null) 'visualConfigJson': visualConfigJson,
      if (visualDiffThreshold != null)
        'visualDiffThreshold': visualDiffThreshold,
      if (lastVisualDiffPercent != null)
        'lastVisualDiffPercent': lastVisualDiffPercent,
      if (isHighPriority != null) 'isHighPriority': isHighPriority,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? url,
    Value<String>? currency,
    Value<double>? currentPrice,
    Value<double?>? targetPrice,
    Value<int?>? lastChecked,
    Value<bool>? isActive,
    Value<bool>? notifyOnDecrease,
    Value<bool>? notifyOnIncrease,
    Value<bool>? notifyOnSignificantChange,
    Value<int>? significantChangePercent,
    Value<int>? createdAt,
    Value<String>? notes,
    Value<bool>? notifyOnTargetHit,
    Value<int>? sortOrder,
    Value<String?>? priceExtractionConfigJson,
    Value<String?>? imageUrl,
    Value<bool>? isDeleted,
    Value<int?>? deletedAt,
    Value<bool>? isOutOfStock,
    Value<int?>? outOfStockSince,
    Value<double?>? pendingPrice,
    Value<int?>? pendingPriceTimestamp,
    Value<int>? reanchorFailureCount,
    Value<int?>? lastReanchorTimestamp,
    Value<String?>? failureReason,
    Value<String?>? pauseReason,
    Value<int?>? nextCheckAt,
    Value<int?>? lastCheckStartedAt,
    Value<String>? preferredFetchMode,
    Value<String>? trackingMode,
    Value<String?>? visualConfigJson,
    Value<int>? visualDiffThreshold,
    Value<double?>? lastVisualDiffPercent,
    Value<bool>? isHighPriority,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      currency: currency ?? this.currency,
      currentPrice: currentPrice ?? this.currentPrice,
      targetPrice: targetPrice ?? this.targetPrice,
      lastChecked: lastChecked ?? this.lastChecked,
      isActive: isActive ?? this.isActive,
      notifyOnDecrease: notifyOnDecrease ?? this.notifyOnDecrease,
      notifyOnIncrease: notifyOnIncrease ?? this.notifyOnIncrease,
      notifyOnSignificantChange:
          notifyOnSignificantChange ?? this.notifyOnSignificantChange,
      significantChangePercent:
          significantChangePercent ?? this.significantChangePercent,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
      notifyOnTargetHit: notifyOnTargetHit ?? this.notifyOnTargetHit,
      sortOrder: sortOrder ?? this.sortOrder,
      priceExtractionConfigJson:
          priceExtractionConfigJson ?? this.priceExtractionConfigJson,
      imageUrl: imageUrl ?? this.imageUrl,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      isOutOfStock: isOutOfStock ?? this.isOutOfStock,
      outOfStockSince: outOfStockSince ?? this.outOfStockSince,
      pendingPrice: pendingPrice ?? this.pendingPrice,
      pendingPriceTimestamp:
          pendingPriceTimestamp ?? this.pendingPriceTimestamp,
      reanchorFailureCount: reanchorFailureCount ?? this.reanchorFailureCount,
      lastReanchorTimestamp:
          lastReanchorTimestamp ?? this.lastReanchorTimestamp,
      failureReason: failureReason ?? this.failureReason,
      pauseReason: pauseReason ?? this.pauseReason,
      nextCheckAt: nextCheckAt ?? this.nextCheckAt,
      lastCheckStartedAt: lastCheckStartedAt ?? this.lastCheckStartedAt,
      preferredFetchMode: preferredFetchMode ?? this.preferredFetchMode,
      trackingMode: trackingMode ?? this.trackingMode,
      visualConfigJson: visualConfigJson ?? this.visualConfigJson,
      visualDiffThreshold: visualDiffThreshold ?? this.visualDiffThreshold,
      lastVisualDiffPercent:
          lastVisualDiffPercent ?? this.lastVisualDiffPercent,
      isHighPriority: isHighPriority ?? this.isHighPriority,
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
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (currentPrice.present) {
      map['currentPrice'] = Variable<double>(currentPrice.value);
    }
    if (targetPrice.present) {
      map['targetPrice'] = Variable<double>(targetPrice.value);
    }
    if (lastChecked.present) {
      map['lastChecked'] = Variable<int>(lastChecked.value);
    }
    if (isActive.present) {
      map['isActive'] = Variable<bool>(isActive.value);
    }
    if (notifyOnDecrease.present) {
      map['notifyOnDecrease'] = Variable<bool>(notifyOnDecrease.value);
    }
    if (notifyOnIncrease.present) {
      map['notifyOnIncrease'] = Variable<bool>(notifyOnIncrease.value);
    }
    if (notifyOnSignificantChange.present) {
      map['notifyOnSignificantChange'] = Variable<bool>(
        notifyOnSignificantChange.value,
      );
    }
    if (significantChangePercent.present) {
      map['significantChangePercent'] = Variable<int>(
        significantChangePercent.value,
      );
    }
    if (createdAt.present) {
      map['createdAt'] = Variable<int>(createdAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (notifyOnTargetHit.present) {
      map['notifyOnTargetHit'] = Variable<bool>(notifyOnTargetHit.value);
    }
    if (sortOrder.present) {
      map['sortOrder'] = Variable<int>(sortOrder.value);
    }
    if (priceExtractionConfigJson.present) {
      map['priceExtractionConfig'] = Variable<String>(
        priceExtractionConfigJson.value,
      );
    }
    if (imageUrl.present) {
      map['imageUrl'] = Variable<String>(imageUrl.value);
    }
    if (isDeleted.present) {
      map['isDeleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deletedAt'] = Variable<int>(deletedAt.value);
    }
    if (isOutOfStock.present) {
      map['isOutOfStock'] = Variable<bool>(isOutOfStock.value);
    }
    if (outOfStockSince.present) {
      map['outOfStockSince'] = Variable<int>(outOfStockSince.value);
    }
    if (pendingPrice.present) {
      map['pendingPrice'] = Variable<double>(pendingPrice.value);
    }
    if (pendingPriceTimestamp.present) {
      map['pendingPriceTimestamp'] = Variable<int>(pendingPriceTimestamp.value);
    }
    if (reanchorFailureCount.present) {
      map['reanchorFailureCount'] = Variable<int>(reanchorFailureCount.value);
    }
    if (lastReanchorTimestamp.present) {
      map['lastReanchorTimestamp'] = Variable<int>(lastReanchorTimestamp.value);
    }
    if (failureReason.present) {
      map['failureReason'] = Variable<String>(failureReason.value);
    }
    if (pauseReason.present) {
      map['pauseReason'] = Variable<String>(pauseReason.value);
    }
    if (nextCheckAt.present) {
      map['nextCheckAt'] = Variable<int>(nextCheckAt.value);
    }
    if (lastCheckStartedAt.present) {
      map['lastCheckStartedAt'] = Variable<int>(lastCheckStartedAt.value);
    }
    if (preferredFetchMode.present) {
      map['preferredFetchMode'] = Variable<String>(preferredFetchMode.value);
    }
    if (trackingMode.present) {
      map['trackingMode'] = Variable<String>(trackingMode.value);
    }
    if (visualConfigJson.present) {
      map['visualConfigJson'] = Variable<String>(visualConfigJson.value);
    }
    if (visualDiffThreshold.present) {
      map['visualDiffThreshold'] = Variable<int>(visualDiffThreshold.value);
    }
    if (lastVisualDiffPercent.present) {
      map['lastVisualDiffPercent'] = Variable<double>(
        lastVisualDiffPercent.value,
      );
    }
    if (isHighPriority.present) {
      map['isHighPriority'] = Variable<bool>(isHighPriority.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('currency: $currency, ')
          ..write('currentPrice: $currentPrice, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('lastChecked: $lastChecked, ')
          ..write('isActive: $isActive, ')
          ..write('notifyOnDecrease: $notifyOnDecrease, ')
          ..write('notifyOnIncrease: $notifyOnIncrease, ')
          ..write('notifyOnSignificantChange: $notifyOnSignificantChange, ')
          ..write('significantChangePercent: $significantChangePercent, ')
          ..write('createdAt: $createdAt, ')
          ..write('notes: $notes, ')
          ..write('notifyOnTargetHit: $notifyOnTargetHit, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('priceExtractionConfigJson: $priceExtractionConfigJson, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isOutOfStock: $isOutOfStock, ')
          ..write('outOfStockSince: $outOfStockSince, ')
          ..write('pendingPrice: $pendingPrice, ')
          ..write('pendingPriceTimestamp: $pendingPriceTimestamp, ')
          ..write('reanchorFailureCount: $reanchorFailureCount, ')
          ..write('lastReanchorTimestamp: $lastReanchorTimestamp, ')
          ..write('failureReason: $failureReason, ')
          ..write('pauseReason: $pauseReason, ')
          ..write('nextCheckAt: $nextCheckAt, ')
          ..write('lastCheckStartedAt: $lastCheckStartedAt, ')
          ..write('preferredFetchMode: $preferredFetchMode, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('visualConfigJson: $visualConfigJson, ')
          ..write('visualDiffThreshold: $visualDiffThreshold, ')
          ..write('lastVisualDiffPercent: $lastVisualDiffPercent, ')
          ..write('isHighPriority: $isHighPriority')
          ..write(')'))
        .toString();
  }
}

class $PriceHistoryEntriesTable extends PriceHistoryEntries
    with TableInfo<$PriceHistoryEntriesTable, PriceHistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriceHistoryEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'productId',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<int> timestamp = GeneratedColumn<int>(
    'timestamp',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, productId, price, timestamp, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceHistoryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('productId')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['productId']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PriceHistoryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceHistoryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}productId'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $PriceHistoryEntriesTable createAlias(String alias) {
    return $PriceHistoryEntriesTable(attachedDatabase, alias);
  }
}

class PriceHistoryEntry extends DataClass
    implements Insertable<PriceHistoryEntry> {
  final int id;
  final int productId;
  final double price;
  final int timestamp;
  final String? note;
  const PriceHistoryEntry({
    required this.id,
    required this.productId,
    required this.price,
    required this.timestamp,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['productId'] = Variable<int>(productId);
    map['price'] = Variable<double>(price);
    map['timestamp'] = Variable<int>(timestamp);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  PriceHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return PriceHistoryEntriesCompanion(
      id: Value(id),
      productId: Value(productId),
      price: Value(price),
      timestamp: Value(timestamp),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory PriceHistoryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceHistoryEntry(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      price: serializer.fromJson<double>(json['price']),
      timestamp: serializer.fromJson<int>(json['timestamp']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'price': serializer.toJson<double>(price),
      'timestamp': serializer.toJson<int>(timestamp),
      'note': serializer.toJson<String?>(note),
    };
  }

  PriceHistoryEntry copyWith({
    int? id,
    int? productId,
    double? price,
    int? timestamp,
    Value<String?> note = const Value.absent(),
  }) => PriceHistoryEntry(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    price: price ?? this.price,
    timestamp: timestamp ?? this.timestamp,
    note: note.present ? note.value : this.note,
  );
  PriceHistoryEntry copyWithCompanion(PriceHistoryEntriesCompanion data) {
    return PriceHistoryEntry(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      price: data.price.present ? data.price.value : this.price,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceHistoryEntry(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('price: $price, ')
          ..write('timestamp: $timestamp, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, productId, price, timestamp, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceHistoryEntry &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.price == this.price &&
          other.timestamp == this.timestamp &&
          other.note == this.note);
}

class PriceHistoryEntriesCompanion extends UpdateCompanion<PriceHistoryEntry> {
  final Value<int> id;
  final Value<int> productId;
  final Value<double> price;
  final Value<int> timestamp;
  final Value<String?> note;
  const PriceHistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.price = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.note = const Value.absent(),
  });
  PriceHistoryEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    required double price,
    required int timestamp,
    this.note = const Value.absent(),
  }) : productId = Value(productId),
       price = Value(price),
       timestamp = Value(timestamp);
  static Insertable<PriceHistoryEntry> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<double>? price,
    Expression<int>? timestamp,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'productId': productId,
      if (price != null) 'price': price,
      if (timestamp != null) 'timestamp': timestamp,
      if (note != null) 'note': note,
    });
  }

  PriceHistoryEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<double>? price,
    Value<int>? timestamp,
    Value<String?>? note,
  }) {
    return PriceHistoryEntriesCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      price: price ?? this.price,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productId.present) {
      map['productId'] = Variable<int>(productId.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<int>(timestamp.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriceHistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('price: $price, ')
          ..write('timestamp: $timestamp, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $NotificationHistoryEntriesTable extends NotificationHistoryEntries
    with TableInfo<$NotificationHistoryEntriesTable, NotificationHistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationHistoryEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'productId',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _productNameMeta = const VerificationMeta(
    'productName',
  );
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
    'productName',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productUrlMeta = const VerificationMeta(
    'productUrl',
  );
  @override
  late final GeneratedColumn<String> productUrl = GeneratedColumn<String>(
    'productUrl',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldPriceMeta = const VerificationMeta(
    'oldPrice',
  );
  @override
  late final GeneratedColumn<double> oldPrice = GeneratedColumn<double>(
    'oldPrice',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newPriceMeta = const VerificationMeta(
    'newPrice',
  );
  @override
  late final GeneratedColumn<double> newPrice = GeneratedColumn<double>(
    'newPrice',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<int> timestamp = GeneratedColumn<int>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeTypeMeta = const VerificationMeta(
    'changeType',
  );
  @override
  late final GeneratedColumn<String> changeType = GeneratedColumn<String>(
    'changeType',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'isRead',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("isRead" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    productName,
    productUrl,
    oldPrice,
    newPrice,
    currency,
    timestamp,
    changeType,
    isRead,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notification_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationHistoryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('productId')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['productId']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('productName')) {
      context.handle(
        _productNameMeta,
        productName.isAcceptableOrUnknown(
          data['productName']!,
          _productNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('productUrl')) {
      context.handle(
        _productUrlMeta,
        productUrl.isAcceptableOrUnknown(data['productUrl']!, _productUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_productUrlMeta);
    }
    if (data.containsKey('oldPrice')) {
      context.handle(
        _oldPriceMeta,
        oldPrice.isAcceptableOrUnknown(data['oldPrice']!, _oldPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_oldPriceMeta);
    }
    if (data.containsKey('newPrice')) {
      context.handle(
        _newPriceMeta,
        newPrice.isAcceptableOrUnknown(data['newPrice']!, _newPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_newPriceMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('changeType')) {
      context.handle(
        _changeTypeMeta,
        changeType.isAcceptableOrUnknown(data['changeType']!, _changeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_changeTypeMeta);
    }
    if (data.containsKey('isRead')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['isRead']!, _isReadMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationHistoryEntry map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationHistoryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}productId'],
      )!,
      productName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}productName'],
      )!,
      productUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}productUrl'],
      )!,
      oldPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}oldPrice'],
      )!,
      newPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}newPrice'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp'],
      )!,
      changeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changeType'],
      )!,
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}isRead'],
      )!,
    );
  }

  @override
  $NotificationHistoryEntriesTable createAlias(String alias) {
    return $NotificationHistoryEntriesTable(attachedDatabase, alias);
  }
}

class NotificationHistoryEntry extends DataClass
    implements Insertable<NotificationHistoryEntry> {
  final int id;
  final int productId;
  final String productName;
  final String productUrl;
  final double oldPrice;
  final double newPrice;
  final String currency;
  final int timestamp;
  final String changeType;
  final bool isRead;
  const NotificationHistoryEntry({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productUrl,
    required this.oldPrice,
    required this.newPrice,
    required this.currency,
    required this.timestamp,
    required this.changeType,
    required this.isRead,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['productId'] = Variable<int>(productId);
    map['productName'] = Variable<String>(productName);
    map['productUrl'] = Variable<String>(productUrl);
    map['oldPrice'] = Variable<double>(oldPrice);
    map['newPrice'] = Variable<double>(newPrice);
    map['currency'] = Variable<String>(currency);
    map['timestamp'] = Variable<int>(timestamp);
    map['changeType'] = Variable<String>(changeType);
    map['isRead'] = Variable<bool>(isRead);
    return map;
  }

  NotificationHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return NotificationHistoryEntriesCompanion(
      id: Value(id),
      productId: Value(productId),
      productName: Value(productName),
      productUrl: Value(productUrl),
      oldPrice: Value(oldPrice),
      newPrice: Value(newPrice),
      currency: Value(currency),
      timestamp: Value(timestamp),
      changeType: Value(changeType),
      isRead: Value(isRead),
    );
  }

  factory NotificationHistoryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationHistoryEntry(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      productName: serializer.fromJson<String>(json['productName']),
      productUrl: serializer.fromJson<String>(json['productUrl']),
      oldPrice: serializer.fromJson<double>(json['oldPrice']),
      newPrice: serializer.fromJson<double>(json['newPrice']),
      currency: serializer.fromJson<String>(json['currency']),
      timestamp: serializer.fromJson<int>(json['timestamp']),
      changeType: serializer.fromJson<String>(json['changeType']),
      isRead: serializer.fromJson<bool>(json['isRead']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'productName': serializer.toJson<String>(productName),
      'productUrl': serializer.toJson<String>(productUrl),
      'oldPrice': serializer.toJson<double>(oldPrice),
      'newPrice': serializer.toJson<double>(newPrice),
      'currency': serializer.toJson<String>(currency),
      'timestamp': serializer.toJson<int>(timestamp),
      'changeType': serializer.toJson<String>(changeType),
      'isRead': serializer.toJson<bool>(isRead),
    };
  }

  NotificationHistoryEntry copyWith({
    int? id,
    int? productId,
    String? productName,
    String? productUrl,
    double? oldPrice,
    double? newPrice,
    String? currency,
    int? timestamp,
    String? changeType,
    bool? isRead,
  }) => NotificationHistoryEntry(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    productName: productName ?? this.productName,
    productUrl: productUrl ?? this.productUrl,
    oldPrice: oldPrice ?? this.oldPrice,
    newPrice: newPrice ?? this.newPrice,
    currency: currency ?? this.currency,
    timestamp: timestamp ?? this.timestamp,
    changeType: changeType ?? this.changeType,
    isRead: isRead ?? this.isRead,
  );
  NotificationHistoryEntry copyWithCompanion(
    NotificationHistoryEntriesCompanion data,
  ) {
    return NotificationHistoryEntry(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      productName: data.productName.present
          ? data.productName.value
          : this.productName,
      productUrl: data.productUrl.present
          ? data.productUrl.value
          : this.productUrl,
      oldPrice: data.oldPrice.present ? data.oldPrice.value : this.oldPrice,
      newPrice: data.newPrice.present ? data.newPrice.value : this.newPrice,
      currency: data.currency.present ? data.currency.value : this.currency,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      changeType: data.changeType.present
          ? data.changeType.value
          : this.changeType,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationHistoryEntry(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('productName: $productName, ')
          ..write('productUrl: $productUrl, ')
          ..write('oldPrice: $oldPrice, ')
          ..write('newPrice: $newPrice, ')
          ..write('currency: $currency, ')
          ..write('timestamp: $timestamp, ')
          ..write('changeType: $changeType, ')
          ..write('isRead: $isRead')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    productName,
    productUrl,
    oldPrice,
    newPrice,
    currency,
    timestamp,
    changeType,
    isRead,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationHistoryEntry &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.productName == this.productName &&
          other.productUrl == this.productUrl &&
          other.oldPrice == this.oldPrice &&
          other.newPrice == this.newPrice &&
          other.currency == this.currency &&
          other.timestamp == this.timestamp &&
          other.changeType == this.changeType &&
          other.isRead == this.isRead);
}

class NotificationHistoryEntriesCompanion
    extends UpdateCompanion<NotificationHistoryEntry> {
  final Value<int> id;
  final Value<int> productId;
  final Value<String> productName;
  final Value<String> productUrl;
  final Value<double> oldPrice;
  final Value<double> newPrice;
  final Value<String> currency;
  final Value<int> timestamp;
  final Value<String> changeType;
  final Value<bool> isRead;
  const NotificationHistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.productName = const Value.absent(),
    this.productUrl = const Value.absent(),
    this.oldPrice = const Value.absent(),
    this.newPrice = const Value.absent(),
    this.currency = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.changeType = const Value.absent(),
    this.isRead = const Value.absent(),
  });
  NotificationHistoryEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    required String productName,
    required String productUrl,
    required double oldPrice,
    required double newPrice,
    required String currency,
    required int timestamp,
    required String changeType,
    this.isRead = const Value.absent(),
  }) : productId = Value(productId),
       productName = Value(productName),
       productUrl = Value(productUrl),
       oldPrice = Value(oldPrice),
       newPrice = Value(newPrice),
       currency = Value(currency),
       timestamp = Value(timestamp),
       changeType = Value(changeType);
  static Insertable<NotificationHistoryEntry> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<String>? productName,
    Expression<String>? productUrl,
    Expression<double>? oldPrice,
    Expression<double>? newPrice,
    Expression<String>? currency,
    Expression<int>? timestamp,
    Expression<String>? changeType,
    Expression<bool>? isRead,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'productId': productId,
      if (productName != null) 'productName': productName,
      if (productUrl != null) 'productUrl': productUrl,
      if (oldPrice != null) 'oldPrice': oldPrice,
      if (newPrice != null) 'newPrice': newPrice,
      if (currency != null) 'currency': currency,
      if (timestamp != null) 'timestamp': timestamp,
      if (changeType != null) 'changeType': changeType,
      if (isRead != null) 'isRead': isRead,
    });
  }

  NotificationHistoryEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<String>? productName,
    Value<String>? productUrl,
    Value<double>? oldPrice,
    Value<double>? newPrice,
    Value<String>? currency,
    Value<int>? timestamp,
    Value<String>? changeType,
    Value<bool>? isRead,
  }) {
    return NotificationHistoryEntriesCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productUrl: productUrl ?? this.productUrl,
      oldPrice: oldPrice ?? this.oldPrice,
      newPrice: newPrice ?? this.newPrice,
      currency: currency ?? this.currency,
      timestamp: timestamp ?? this.timestamp,
      changeType: changeType ?? this.changeType,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productId.present) {
      map['productId'] = Variable<int>(productId.value);
    }
    if (productName.present) {
      map['productName'] = Variable<String>(productName.value);
    }
    if (productUrl.present) {
      map['productUrl'] = Variable<String>(productUrl.value);
    }
    if (oldPrice.present) {
      map['oldPrice'] = Variable<double>(oldPrice.value);
    }
    if (newPrice.present) {
      map['newPrice'] = Variable<double>(newPrice.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<int>(timestamp.value);
    }
    if (changeType.present) {
      map['changeType'] = Variable<String>(changeType.value);
    }
    if (isRead.present) {
      map['isRead'] = Variable<bool>(isRead.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationHistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('productName: $productName, ')
          ..write('productUrl: $productUrl, ')
          ..write('oldPrice: $oldPrice, ')
          ..write('newPrice: $newPrice, ')
          ..write('currency: $currency, ')
          ..write('timestamp: $timestamp, ')
          ..write('changeType: $changeType, ')
          ..write('isRead: $isRead')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _colorArgbMeta = const VerificationMeta(
    'colorArgb',
  );
  @override
  late final GeneratedColumn<int> colorArgb = GeneratedColumn<int>(
    'colorArgb',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'createdAt',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, colorArgb, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tag> instance, {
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
    if (data.containsKey('colorArgb')) {
      context.handle(
        _colorArgbMeta,
        colorArgb.isAcceptableOrUnknown(data['colorArgb']!, _colorArgbMeta),
      );
    } else if (isInserting) {
      context.missing(_colorArgbMeta);
    }
    if (data.containsKey('createdAt')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['createdAt']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}colorArgb'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}createdAt'],
      )!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class Tag extends DataClass implements Insertable<Tag> {
  final int id;
  final String name;
  final int colorArgb;
  final int createdAt;
  const Tag({
    required this.id,
    required this.name,
    required this.colorArgb,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['colorArgb'] = Variable<int>(colorArgb);
    map['createdAt'] = Variable<int>(createdAt);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      name: Value(name),
      colorArgb: Value(colorArgb),
      createdAt: Value(createdAt),
    );
  }

  factory Tag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorArgb: serializer.fromJson<int>(json['colorArgb']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorArgb': serializer.toJson<int>(colorArgb),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  Tag copyWith({int? id, String? name, int? colorArgb, int? createdAt}) => Tag(
    id: id ?? this.id,
    name: name ?? this.name,
    colorArgb: colorArgb ?? this.colorArgb,
    createdAt: createdAt ?? this.createdAt,
  );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorArgb: data.colorArgb.present ? data.colorArgb.value : this.colorArgb,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorArgb: $colorArgb, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorArgb, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorArgb == this.colorArgb &&
          other.createdAt == this.createdAt);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorArgb;
  final Value<int> createdAt;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorArgb = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorArgb,
    required int createdAt,
  }) : name = Value(name),
       colorArgb = Value(colorArgb),
       createdAt = Value(createdAt);
  static Insertable<Tag> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorArgb,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorArgb != null) 'colorArgb': colorArgb,
      if (createdAt != null) 'createdAt': createdAt,
    });
  }

  TagsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorArgb,
    Value<int>? createdAt,
  }) {
    return TagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorArgb: colorArgb ?? this.colorArgb,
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
    if (colorArgb.present) {
      map['colorArgb'] = Variable<int>(colorArgb.value);
    }
    if (createdAt.present) {
      map['createdAt'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorArgb: $colorArgb, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ProductTagsTable extends ProductTags
    with TableInfo<$ProductTagsTable, ProductTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'productId',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tagId',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [productId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('productId')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['productId']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('tagId')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tagId']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId, tagId};
  @override
  ProductTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductTag(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}productId'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tagId'],
      )!,
    );
  }

  @override
  $ProductTagsTable createAlias(String alias) {
    return $ProductTagsTable(attachedDatabase, alias);
  }
}

class ProductTag extends DataClass implements Insertable<ProductTag> {
  final int productId;
  final int tagId;
  const ProductTag({required this.productId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['productId'] = Variable<int>(productId);
    map['tagId'] = Variable<int>(tagId);
    return map;
  }

  ProductTagsCompanion toCompanion(bool nullToAbsent) {
    return ProductTagsCompanion(
      productId: Value(productId),
      tagId: Value(tagId),
    );
  }

  factory ProductTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductTag(
      productId: serializer.fromJson<int>(json['productId']),
      tagId: serializer.fromJson<int>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<int>(productId),
      'tagId': serializer.toJson<int>(tagId),
    };
  }

  ProductTag copyWith({int? productId, int? tagId}) => ProductTag(
    productId: productId ?? this.productId,
    tagId: tagId ?? this.tagId,
  );
  ProductTag copyWithCompanion(ProductTagsCompanion data) {
    return ProductTag(
      productId: data.productId.present ? data.productId.value : this.productId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductTag(')
          ..write('productId: $productId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(productId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductTag &&
          other.productId == this.productId &&
          other.tagId == this.tagId);
}

class ProductTagsCompanion extends UpdateCompanion<ProductTag> {
  final Value<int> productId;
  final Value<int> tagId;
  final Value<int> rowid;
  const ProductTagsCompanion({
    this.productId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductTagsCompanion.insert({
    required int productId,
    required int tagId,
    this.rowid = const Value.absent(),
  }) : productId = Value(productId),
       tagId = Value(tagId);
  static Insertable<ProductTag> custom({
    Expression<int>? productId,
    Expression<int>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'productId': productId,
      if (tagId != null) 'tagId': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductTagsCompanion copyWith({
    Value<int>? productId,
    Value<int>? tagId,
    Value<int>? rowid,
  }) {
    return ProductTagsCompanion(
      productId: productId ?? this.productId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['productId'] = Variable<int>(productId.value);
    }
    if (tagId.present) {
      map['tagId'] = Variable<int>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductTagsCompanion(')
          ..write('productId: $productId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WatchLogEntriesTable extends WatchLogEntries
    with TableInfo<$WatchLogEntriesTable, WatchLogEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchLogEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'productId',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<int> timestamp = GeneratedColumn<int>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledForMeta = const VerificationMeta(
    'scheduledFor',
  );
  @override
  late final GeneratedColumn<int> scheduledFor = GeneratedColumn<int>(
    'scheduledFor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _triggerMeta = const VerificationMeta(
    'trigger',
  );
  @override
  late final GeneratedColumn<String> trigger = GeneratedColumn<String>(
    'trigger',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousPriceMeta = const VerificationMeta(
    'previousPrice',
  );
  @override
  late final GeneratedColumn<double> previousPrice = GeneratedColumn<double>(
    'previousPrice',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observedPriceMeta = const VerificationMeta(
    'observedPrice',
  );
  @override
  late final GeneratedColumn<double> observedPrice = GeneratedColumn<double>(
    'observedPrice',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deltaAmountMeta = const VerificationMeta(
    'deltaAmount',
  );
  @override
  late final GeneratedColumn<double> deltaAmount = GeneratedColumn<double>(
    'deltaAmount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deltaPercentMeta = const VerificationMeta(
    'deltaPercent',
  );
  @override
  late final GeneratedColumn<double> deltaPercent = GeneratedColumn<double>(
    'deltaPercent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fetchMethodMeta = const VerificationMeta(
    'fetchMethod',
  );
  @override
  late final GeneratedColumn<String> fetchMethod = GeneratedColumn<String>(
    'fetchMethod',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'durationMs',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productId,
    timestamp,
    scheduledFor,
    trigger,
    status,
    previousPrice,
    observedPrice,
    deltaAmount,
    deltaPercent,
    currency,
    fetchMethod,
    durationMs,
    message,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watch_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WatchLogEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('productId')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['productId']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('scheduledFor')) {
      context.handle(
        _scheduledForMeta,
        scheduledFor.isAcceptableOrUnknown(
          data['scheduledFor']!,
          _scheduledForMeta,
        ),
      );
    }
    if (data.containsKey('trigger')) {
      context.handle(
        _triggerMeta,
        trigger.isAcceptableOrUnknown(data['trigger']!, _triggerMeta),
      );
    } else if (isInserting) {
      context.missing(_triggerMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('previousPrice')) {
      context.handle(
        _previousPriceMeta,
        previousPrice.isAcceptableOrUnknown(
          data['previousPrice']!,
          _previousPriceMeta,
        ),
      );
    }
    if (data.containsKey('observedPrice')) {
      context.handle(
        _observedPriceMeta,
        observedPrice.isAcceptableOrUnknown(
          data['observedPrice']!,
          _observedPriceMeta,
        ),
      );
    }
    if (data.containsKey('deltaAmount')) {
      context.handle(
        _deltaAmountMeta,
        deltaAmount.isAcceptableOrUnknown(
          data['deltaAmount']!,
          _deltaAmountMeta,
        ),
      );
    }
    if (data.containsKey('deltaPercent')) {
      context.handle(
        _deltaPercentMeta,
        deltaPercent.isAcceptableOrUnknown(
          data['deltaPercent']!,
          _deltaPercentMeta,
        ),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('fetchMethod')) {
      context.handle(
        _fetchMethodMeta,
        fetchMethod.isAcceptableOrUnknown(
          data['fetchMethod']!,
          _fetchMethodMeta,
        ),
      );
    }
    if (data.containsKey('durationMs')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['durationMs']!, _durationMsMeta),
      );
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WatchLogEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchLogEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}productId'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp'],
      )!,
      scheduledFor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduledFor'],
      ),
      trigger: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      previousPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}previousPrice'],
      ),
      observedPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}observedPrice'],
      ),
      deltaAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deltaAmount'],
      ),
      deltaPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deltaPercent'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      ),
      fetchMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fetchMethod'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}durationMs'],
      ),
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      ),
    );
  }

  @override
  $WatchLogEntriesTable createAlias(String alias) {
    return $WatchLogEntriesTable(attachedDatabase, alias);
  }
}

class WatchLogEntry extends DataClass implements Insertable<WatchLogEntry> {
  final int id;
  final int productId;
  final int timestamp;
  final int? scheduledFor;
  final String trigger;
  final String status;
  final double? previousPrice;
  final double? observedPrice;
  final double? deltaAmount;
  final double? deltaPercent;
  final String? currency;
  final String? fetchMethod;
  final int? durationMs;
  final String? message;
  const WatchLogEntry({
    required this.id,
    required this.productId,
    required this.timestamp,
    this.scheduledFor,
    required this.trigger,
    required this.status,
    this.previousPrice,
    this.observedPrice,
    this.deltaAmount,
    this.deltaPercent,
    this.currency,
    this.fetchMethod,
    this.durationMs,
    this.message,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['productId'] = Variable<int>(productId);
    map['timestamp'] = Variable<int>(timestamp);
    if (!nullToAbsent || scheduledFor != null) {
      map['scheduledFor'] = Variable<int>(scheduledFor);
    }
    map['trigger'] = Variable<String>(trigger);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || previousPrice != null) {
      map['previousPrice'] = Variable<double>(previousPrice);
    }
    if (!nullToAbsent || observedPrice != null) {
      map['observedPrice'] = Variable<double>(observedPrice);
    }
    if (!nullToAbsent || deltaAmount != null) {
      map['deltaAmount'] = Variable<double>(deltaAmount);
    }
    if (!nullToAbsent || deltaPercent != null) {
      map['deltaPercent'] = Variable<double>(deltaPercent);
    }
    if (!nullToAbsent || currency != null) {
      map['currency'] = Variable<String>(currency);
    }
    if (!nullToAbsent || fetchMethod != null) {
      map['fetchMethod'] = Variable<String>(fetchMethod);
    }
    if (!nullToAbsent || durationMs != null) {
      map['durationMs'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || message != null) {
      map['message'] = Variable<String>(message);
    }
    return map;
  }

  WatchLogEntriesCompanion toCompanion(bool nullToAbsent) {
    return WatchLogEntriesCompanion(
      id: Value(id),
      productId: Value(productId),
      timestamp: Value(timestamp),
      scheduledFor: scheduledFor == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledFor),
      trigger: Value(trigger),
      status: Value(status),
      previousPrice: previousPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(previousPrice),
      observedPrice: observedPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(observedPrice),
      deltaAmount: deltaAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(deltaAmount),
      deltaPercent: deltaPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(deltaPercent),
      currency: currency == null && nullToAbsent
          ? const Value.absent()
          : Value(currency),
      fetchMethod: fetchMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(fetchMethod),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      message: message == null && nullToAbsent
          ? const Value.absent()
          : Value(message),
    );
  }

  factory WatchLogEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchLogEntry(
      id: serializer.fromJson<int>(json['id']),
      productId: serializer.fromJson<int>(json['productId']),
      timestamp: serializer.fromJson<int>(json['timestamp']),
      scheduledFor: serializer.fromJson<int?>(json['scheduledFor']),
      trigger: serializer.fromJson<String>(json['trigger']),
      status: serializer.fromJson<String>(json['status']),
      previousPrice: serializer.fromJson<double?>(json['previousPrice']),
      observedPrice: serializer.fromJson<double?>(json['observedPrice']),
      deltaAmount: serializer.fromJson<double?>(json['deltaAmount']),
      deltaPercent: serializer.fromJson<double?>(json['deltaPercent']),
      currency: serializer.fromJson<String?>(json['currency']),
      fetchMethod: serializer.fromJson<String?>(json['fetchMethod']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      message: serializer.fromJson<String?>(json['message']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productId': serializer.toJson<int>(productId),
      'timestamp': serializer.toJson<int>(timestamp),
      'scheduledFor': serializer.toJson<int?>(scheduledFor),
      'trigger': serializer.toJson<String>(trigger),
      'status': serializer.toJson<String>(status),
      'previousPrice': serializer.toJson<double?>(previousPrice),
      'observedPrice': serializer.toJson<double?>(observedPrice),
      'deltaAmount': serializer.toJson<double?>(deltaAmount),
      'deltaPercent': serializer.toJson<double?>(deltaPercent),
      'currency': serializer.toJson<String?>(currency),
      'fetchMethod': serializer.toJson<String?>(fetchMethod),
      'durationMs': serializer.toJson<int?>(durationMs),
      'message': serializer.toJson<String?>(message),
    };
  }

  WatchLogEntry copyWith({
    int? id,
    int? productId,
    int? timestamp,
    Value<int?> scheduledFor = const Value.absent(),
    String? trigger,
    String? status,
    Value<double?> previousPrice = const Value.absent(),
    Value<double?> observedPrice = const Value.absent(),
    Value<double?> deltaAmount = const Value.absent(),
    Value<double?> deltaPercent = const Value.absent(),
    Value<String?> currency = const Value.absent(),
    Value<String?> fetchMethod = const Value.absent(),
    Value<int?> durationMs = const Value.absent(),
    Value<String?> message = const Value.absent(),
  }) => WatchLogEntry(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    timestamp: timestamp ?? this.timestamp,
    scheduledFor: scheduledFor.present ? scheduledFor.value : this.scheduledFor,
    trigger: trigger ?? this.trigger,
    status: status ?? this.status,
    previousPrice: previousPrice.present
        ? previousPrice.value
        : this.previousPrice,
    observedPrice: observedPrice.present
        ? observedPrice.value
        : this.observedPrice,
    deltaAmount: deltaAmount.present ? deltaAmount.value : this.deltaAmount,
    deltaPercent: deltaPercent.present ? deltaPercent.value : this.deltaPercent,
    currency: currency.present ? currency.value : this.currency,
    fetchMethod: fetchMethod.present ? fetchMethod.value : this.fetchMethod,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    message: message.present ? message.value : this.message,
  );
  WatchLogEntry copyWithCompanion(WatchLogEntriesCompanion data) {
    return WatchLogEntry(
      id: data.id.present ? data.id.value : this.id,
      productId: data.productId.present ? data.productId.value : this.productId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      scheduledFor: data.scheduledFor.present
          ? data.scheduledFor.value
          : this.scheduledFor,
      trigger: data.trigger.present ? data.trigger.value : this.trigger,
      status: data.status.present ? data.status.value : this.status,
      previousPrice: data.previousPrice.present
          ? data.previousPrice.value
          : this.previousPrice,
      observedPrice: data.observedPrice.present
          ? data.observedPrice.value
          : this.observedPrice,
      deltaAmount: data.deltaAmount.present
          ? data.deltaAmount.value
          : this.deltaAmount,
      deltaPercent: data.deltaPercent.present
          ? data.deltaPercent.value
          : this.deltaPercent,
      currency: data.currency.present ? data.currency.value : this.currency,
      fetchMethod: data.fetchMethod.present
          ? data.fetchMethod.value
          : this.fetchMethod,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      message: data.message.present ? data.message.value : this.message,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchLogEntry(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('timestamp: $timestamp, ')
          ..write('scheduledFor: $scheduledFor, ')
          ..write('trigger: $trigger, ')
          ..write('status: $status, ')
          ..write('previousPrice: $previousPrice, ')
          ..write('observedPrice: $observedPrice, ')
          ..write('deltaAmount: $deltaAmount, ')
          ..write('deltaPercent: $deltaPercent, ')
          ..write('currency: $currency, ')
          ..write('fetchMethod: $fetchMethod, ')
          ..write('durationMs: $durationMs, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productId,
    timestamp,
    scheduledFor,
    trigger,
    status,
    previousPrice,
    observedPrice,
    deltaAmount,
    deltaPercent,
    currency,
    fetchMethod,
    durationMs,
    message,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchLogEntry &&
          other.id == this.id &&
          other.productId == this.productId &&
          other.timestamp == this.timestamp &&
          other.scheduledFor == this.scheduledFor &&
          other.trigger == this.trigger &&
          other.status == this.status &&
          other.previousPrice == this.previousPrice &&
          other.observedPrice == this.observedPrice &&
          other.deltaAmount == this.deltaAmount &&
          other.deltaPercent == this.deltaPercent &&
          other.currency == this.currency &&
          other.fetchMethod == this.fetchMethod &&
          other.durationMs == this.durationMs &&
          other.message == this.message);
}

class WatchLogEntriesCompanion extends UpdateCompanion<WatchLogEntry> {
  final Value<int> id;
  final Value<int> productId;
  final Value<int> timestamp;
  final Value<int?> scheduledFor;
  final Value<String> trigger;
  final Value<String> status;
  final Value<double?> previousPrice;
  final Value<double?> observedPrice;
  final Value<double?> deltaAmount;
  final Value<double?> deltaPercent;
  final Value<String?> currency;
  final Value<String?> fetchMethod;
  final Value<int?> durationMs;
  final Value<String?> message;
  const WatchLogEntriesCompanion({
    this.id = const Value.absent(),
    this.productId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.scheduledFor = const Value.absent(),
    this.trigger = const Value.absent(),
    this.status = const Value.absent(),
    this.previousPrice = const Value.absent(),
    this.observedPrice = const Value.absent(),
    this.deltaAmount = const Value.absent(),
    this.deltaPercent = const Value.absent(),
    this.currency = const Value.absent(),
    this.fetchMethod = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.message = const Value.absent(),
  });
  WatchLogEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int productId,
    required int timestamp,
    this.scheduledFor = const Value.absent(),
    required String trigger,
    required String status,
    this.previousPrice = const Value.absent(),
    this.observedPrice = const Value.absent(),
    this.deltaAmount = const Value.absent(),
    this.deltaPercent = const Value.absent(),
    this.currency = const Value.absent(),
    this.fetchMethod = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.message = const Value.absent(),
  }) : productId = Value(productId),
       timestamp = Value(timestamp),
       trigger = Value(trigger),
       status = Value(status);
  static Insertable<WatchLogEntry> custom({
    Expression<int>? id,
    Expression<int>? productId,
    Expression<int>? timestamp,
    Expression<int>? scheduledFor,
    Expression<String>? trigger,
    Expression<String>? status,
    Expression<double>? previousPrice,
    Expression<double>? observedPrice,
    Expression<double>? deltaAmount,
    Expression<double>? deltaPercent,
    Expression<String>? currency,
    Expression<String>? fetchMethod,
    Expression<int>? durationMs,
    Expression<String>? message,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productId != null) 'productId': productId,
      if (timestamp != null) 'timestamp': timestamp,
      if (scheduledFor != null) 'scheduledFor': scheduledFor,
      if (trigger != null) 'trigger': trigger,
      if (status != null) 'status': status,
      if (previousPrice != null) 'previousPrice': previousPrice,
      if (observedPrice != null) 'observedPrice': observedPrice,
      if (deltaAmount != null) 'deltaAmount': deltaAmount,
      if (deltaPercent != null) 'deltaPercent': deltaPercent,
      if (currency != null) 'currency': currency,
      if (fetchMethod != null) 'fetchMethod': fetchMethod,
      if (durationMs != null) 'durationMs': durationMs,
      if (message != null) 'message': message,
    });
  }

  WatchLogEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? productId,
    Value<int>? timestamp,
    Value<int?>? scheduledFor,
    Value<String>? trigger,
    Value<String>? status,
    Value<double?>? previousPrice,
    Value<double?>? observedPrice,
    Value<double?>? deltaAmount,
    Value<double?>? deltaPercent,
    Value<String?>? currency,
    Value<String?>? fetchMethod,
    Value<int?>? durationMs,
    Value<String?>? message,
  }) {
    return WatchLogEntriesCompanion(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      timestamp: timestamp ?? this.timestamp,
      scheduledFor: scheduledFor ?? this.scheduledFor,
      trigger: trigger ?? this.trigger,
      status: status ?? this.status,
      previousPrice: previousPrice ?? this.previousPrice,
      observedPrice: observedPrice ?? this.observedPrice,
      deltaAmount: deltaAmount ?? this.deltaAmount,
      deltaPercent: deltaPercent ?? this.deltaPercent,
      currency: currency ?? this.currency,
      fetchMethod: fetchMethod ?? this.fetchMethod,
      durationMs: durationMs ?? this.durationMs,
      message: message ?? this.message,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productId.present) {
      map['productId'] = Variable<int>(productId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<int>(timestamp.value);
    }
    if (scheduledFor.present) {
      map['scheduledFor'] = Variable<int>(scheduledFor.value);
    }
    if (trigger.present) {
      map['trigger'] = Variable<String>(trigger.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (previousPrice.present) {
      map['previousPrice'] = Variable<double>(previousPrice.value);
    }
    if (observedPrice.present) {
      map['observedPrice'] = Variable<double>(observedPrice.value);
    }
    if (deltaAmount.present) {
      map['deltaAmount'] = Variable<double>(deltaAmount.value);
    }
    if (deltaPercent.present) {
      map['deltaPercent'] = Variable<double>(deltaPercent.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (fetchMethod.present) {
      map['fetchMethod'] = Variable<String>(fetchMethod.value);
    }
    if (durationMs.present) {
      map['durationMs'] = Variable<int>(durationMs.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchLogEntriesCompanion(')
          ..write('id: $id, ')
          ..write('productId: $productId, ')
          ..write('timestamp: $timestamp, ')
          ..write('scheduledFor: $scheduledFor, ')
          ..write('trigger: $trigger, ')
          ..write('status: $status, ')
          ..write('previousPrice: $previousPrice, ')
          ..write('observedPrice: $observedPrice, ')
          ..write('deltaAmount: $deltaAmount, ')
          ..write('deltaPercent: $deltaPercent, ')
          ..write('currency: $currency, ')
          ..write('fetchMethod: $fetchMethod, ')
          ..write('durationMs: $durationMs, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $PriceHistoryEntriesTable priceHistoryEntries =
      $PriceHistoryEntriesTable(this);
  late final $NotificationHistoryEntriesTable notificationHistoryEntries =
      $NotificationHistoryEntriesTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $ProductTagsTable productTags = $ProductTagsTable(this);
  late final $WatchLogEntriesTable watchLogEntries = $WatchLogEntriesTable(
    this,
  );
  late final Index idxProductsActive = Index(
    'idx_products_active',
    'CREATE INDEX idx_products_active ON products (isActive)',
  );
  late final Index idxProductsDeleted = Index(
    'idx_products_deleted',
    'CREATE INDEX idx_products_deleted ON products (isDeleted)',
  );
  late final Index idxPriceHistoryProductTs = Index(
    'idx_price_history_product_ts',
    'CREATE INDEX idx_price_history_product_ts ON price_history (productId, timestamp)',
  );
  late final Index idxNotifProduct = Index(
    'idx_notif_product',
    'CREATE INDEX idx_notif_product ON notification_history (productId)',
  );
  late final Index idxTagsName = Index(
    'idx_tags_name',
    'CREATE UNIQUE INDEX idx_tags_name ON tags (name)',
  );
  late final Index idxProductTagsTag = Index(
    'idx_product_tags_tag',
    'CREATE INDEX idx_product_tags_tag ON product_tags (tagId)',
  );
  late final Index idxWatchLogsProductTs = Index(
    'idx_watch_logs_product_ts',
    'CREATE INDEX idx_watch_logs_product_ts ON watch_logs (productId, timestamp)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    products,
    priceHistoryEntries,
    notificationHistoryEntries,
    tags,
    productTags,
    watchLogEntries,
    idxProductsActive,
    idxProductsDeleted,
    idxPriceHistoryProductTs,
    idxNotifProduct,
    idxTagsName,
    idxProductTagsTag,
    idxWatchLogsProductTs,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('price_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('notification_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('product_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('product_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'products',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('watch_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  required String name,
  required String url,
  Value<String> currency,
  required double currentPrice,
  Value<double?> targetPrice,
  Value<int?> lastChecked,
  Value<bool> isActive,
  Value<bool> notifyOnDecrease,
  Value<bool> notifyOnIncrease,
  Value<bool> notifyOnSignificantChange,
  Value<int> significantChangePercent,
  required int createdAt,
  Value<String> notes,
  Value<bool> notifyOnTargetHit,
  Value<int> sortOrder,
  Value<String?> priceExtractionConfigJson,
  Value<String?> imageUrl,
  Value<bool> isDeleted,
  Value<int?> deletedAt,
  Value<bool> isOutOfStock,
  Value<int?> outOfStockSince,
  Value<double?> pendingPrice,
  Value<int?> pendingPriceTimestamp,
  Value<int> reanchorFailureCount,
  Value<int?> lastReanchorTimestamp,
  Value<String?> failureReason,
  Value<String?> pauseReason,
  Value<int?> nextCheckAt,
  Value<int?> lastCheckStartedAt,
  Value<String> preferredFetchMode,
  Value<String> trackingMode,
  Value<String?> visualConfigJson,
  Value<int> visualDiffThreshold,
  Value<double?> lastVisualDiffPercent,
  Value<bool> isHighPriority,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> url,
  Value<String> currency,
  Value<double> currentPrice,
  Value<double?> targetPrice,
  Value<int?> lastChecked,
  Value<bool> isActive,
  Value<bool> notifyOnDecrease,
  Value<bool> notifyOnIncrease,
  Value<bool> notifyOnSignificantChange,
  Value<int> significantChangePercent,
  Value<int> createdAt,
  Value<String> notes,
  Value<bool> notifyOnTargetHit,
  Value<int> sortOrder,
  Value<String?> priceExtractionConfigJson,
  Value<String?> imageUrl,
  Value<bool> isDeleted,
  Value<int?> deletedAt,
  Value<bool> isOutOfStock,
  Value<int?> outOfStockSince,
  Value<double?> pendingPrice,
  Value<int?> pendingPriceTimestamp,
  Value<int> reanchorFailureCount,
  Value<int?> lastReanchorTimestamp,
  Value<String?> failureReason,
  Value<String?> pauseReason,
  Value<int?> nextCheckAt,
  Value<int?> lastCheckStartedAt,
  Value<String> preferredFetchMode,
  Value<String> trackingMode,
  Value<String?> visualConfigJson,
  Value<int> visualDiffThreshold,
  Value<double?> lastVisualDiffPercent,
  Value<bool> isHighPriority,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PriceHistoryEntriesTable, List<PriceHistoryEntry>>
  _priceHistoryEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.priceHistoryEntries,
        aliasName: 'products__id__price_history__productId',
      );

  $$PriceHistoryEntriesTableProcessedTableManager get priceHistoryEntriesRefs {
    final manager = $$PriceHistoryEntriesTableTableManager(
      $_db,
      $_db.priceHistoryEntries,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _priceHistoryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $NotificationHistoryEntriesTable,
    List<NotificationHistoryEntry>
  >
  _notificationHistoryEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.notificationHistoryEntries,
        aliasName: 'products__id__notification_history__productId',
      );

  $$NotificationHistoryEntriesTableProcessedTableManager
  get notificationHistoryEntriesRefs {
    final manager = $$NotificationHistoryEntriesTableTableManager(
      $_db,
      $_db.notificationHistoryEntries,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _notificationHistoryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductTagsTable, List<ProductTag>>
  _productTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.productTags,
    aliasName: 'products__id__product_tags__productId',
  );

  $$ProductTagsTableProcessedTableManager get productTagsRefs {
    final manager = $$ProductTagsTableTableManager(
      $_db,
      $_db.productTags,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WatchLogEntriesTable, List<WatchLogEntry>>
  _watchLogEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.watchLogEntries,
    aliasName: 'products__id__watch_logs__productId',
  );

  $$WatchLogEntriesTableProcessedTableManager get watchLogEntriesRefs {
    final manager = $$WatchLogEntriesTableTableManager(
      $_db,
      $_db.watchLogEntries,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _watchLogEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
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

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentPrice => $composableBuilder(
    column: $table.currentPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastChecked => $composableBuilder(
    column: $table.lastChecked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnDecrease => $composableBuilder(
    column: $table.notifyOnDecrease,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnIncrease => $composableBuilder(
    column: $table.notifyOnIncrease,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnSignificantChange => $composableBuilder(
    column: $table.notifyOnSignificantChange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get significantChangePercent => $composableBuilder(
    column: $table.significantChangePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnTargetHit => $composableBuilder(
    column: $table.notifyOnTargetHit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceExtractionConfigJson => $composableBuilder(
    column: $table.priceExtractionConfigJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOutOfStock => $composableBuilder(
    column: $table.isOutOfStock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get outOfStockSince => $composableBuilder(
    column: $table.outOfStockSince,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pendingPrice => $composableBuilder(
    column: $table.pendingPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendingPriceTimestamp => $composableBuilder(
    column: $table.pendingPriceTimestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reanchorFailureCount => $composableBuilder(
    column: $table.reanchorFailureCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastReanchorTimestamp => $composableBuilder(
    column: $table.lastReanchorTimestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failureReason => $composableBuilder(
    column: $table.failureReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pauseReason => $composableBuilder(
    column: $table.pauseReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextCheckAt => $composableBuilder(
    column: $table.nextCheckAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastCheckStartedAt => $composableBuilder(
    column: $table.lastCheckStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredFetchMode => $composableBuilder(
    column: $table.preferredFetchMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visualConfigJson => $composableBuilder(
    column: $table.visualConfigJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get visualDiffThreshold => $composableBuilder(
    column: $table.visualDiffThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastVisualDiffPercent => $composableBuilder(
    column: $table.lastVisualDiffPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHighPriority => $composableBuilder(
    column: $table.isHighPriority,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> priceHistoryEntriesRefs(
    Expression<bool> Function($$PriceHistoryEntriesTableFilterComposer f) f,
  ) {
    final $$PriceHistoryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceHistoryEntries,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceHistoryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.priceHistoryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> notificationHistoryEntriesRefs(
    Expression<bool> Function($$NotificationHistoryEntriesTableFilterComposer f)
    f,
  ) {
    final $$NotificationHistoryEntriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.notificationHistoryEntries,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NotificationHistoryEntriesTableFilterComposer(
                $db: $db,
                $table: $db.notificationHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> productTagsRefs(
    Expression<bool> Function($$ProductTagsTableFilterComposer f) f,
  ) {
    final $$ProductTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productTags,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductTagsTableFilterComposer(
            $db: $db,
            $table: $db.productTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> watchLogEntriesRefs(
    Expression<bool> Function($$WatchLogEntriesTableFilterComposer f) f,
  ) {
    final $$WatchLogEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchLogEntries,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchLogEntriesTableFilterComposer(
            $db: $db,
            $table: $db.watchLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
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

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentPrice => $composableBuilder(
    column: $table.currentPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastChecked => $composableBuilder(
    column: $table.lastChecked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnDecrease => $composableBuilder(
    column: $table.notifyOnDecrease,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnIncrease => $composableBuilder(
    column: $table.notifyOnIncrease,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnSignificantChange => $composableBuilder(
    column: $table.notifyOnSignificantChange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get significantChangePercent => $composableBuilder(
    column: $table.significantChangePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnTargetHit => $composableBuilder(
    column: $table.notifyOnTargetHit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceExtractionConfigJson => $composableBuilder(
    column: $table.priceExtractionConfigJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOutOfStock => $composableBuilder(
    column: $table.isOutOfStock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get outOfStockSince => $composableBuilder(
    column: $table.outOfStockSince,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pendingPrice => $composableBuilder(
    column: $table.pendingPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendingPriceTimestamp => $composableBuilder(
    column: $table.pendingPriceTimestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reanchorFailureCount => $composableBuilder(
    column: $table.reanchorFailureCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastReanchorTimestamp => $composableBuilder(
    column: $table.lastReanchorTimestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failureReason => $composableBuilder(
    column: $table.failureReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pauseReason => $composableBuilder(
    column: $table.pauseReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextCheckAt => $composableBuilder(
    column: $table.nextCheckAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastCheckStartedAt => $composableBuilder(
    column: $table.lastCheckStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredFetchMode => $composableBuilder(
    column: $table.preferredFetchMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visualConfigJson => $composableBuilder(
    column: $table.visualConfigJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get visualDiffThreshold => $composableBuilder(
    column: $table.visualDiffThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastVisualDiffPercent => $composableBuilder(
    column: $table.lastVisualDiffPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHighPriority => $composableBuilder(
    column: $table.isHighPriority,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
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

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get currentPrice => $composableBuilder(
    column: $table.currentPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastChecked => $composableBuilder(
    column: $table.lastChecked,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get notifyOnDecrease => $composableBuilder(
    column: $table.notifyOnDecrease,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnIncrease => $composableBuilder(
    column: $table.notifyOnIncrease,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnSignificantChange => $composableBuilder(
    column: $table.notifyOnSignificantChange,
    builder: (column) => column,
  );

  GeneratedColumn<int> get significantChangePercent => $composableBuilder(
    column: $table.significantChangePercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get notifyOnTargetHit => $composableBuilder(
    column: $table.notifyOnTargetHit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get priceExtractionConfigJson => $composableBuilder(
    column: $table.priceExtractionConfigJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isOutOfStock => $composableBuilder(
    column: $table.isOutOfStock,
    builder: (column) => column,
  );

  GeneratedColumn<int> get outOfStockSince => $composableBuilder(
    column: $table.outOfStockSince,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pendingPrice => $composableBuilder(
    column: $table.pendingPrice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pendingPriceTimestamp => $composableBuilder(
    column: $table.pendingPriceTimestamp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reanchorFailureCount => $composableBuilder(
    column: $table.reanchorFailureCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastReanchorTimestamp => $composableBuilder(
    column: $table.lastReanchorTimestamp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get failureReason => $composableBuilder(
    column: $table.failureReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pauseReason => $composableBuilder(
    column: $table.pauseReason,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextCheckAt => $composableBuilder(
    column: $table.nextCheckAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastCheckStartedAt => $composableBuilder(
    column: $table.lastCheckStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredFetchMode => $composableBuilder(
    column: $table.preferredFetchMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visualConfigJson => $composableBuilder(
    column: $table.visualConfigJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get visualDiffThreshold => $composableBuilder(
    column: $table.visualDiffThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lastVisualDiffPercent => $composableBuilder(
    column: $table.lastVisualDiffPercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isHighPriority => $composableBuilder(
    column: $table.isHighPriority,
    builder: (column) => column,
  );

  Expression<T> priceHistoryEntriesRefs<T extends Object>(
    Expression<T> Function($$PriceHistoryEntriesTableAnnotationComposer a) f,
  ) {
    final $$PriceHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.priceHistoryEntries,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PriceHistoryEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.priceHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> notificationHistoryEntriesRefs<T extends Object>(
    Expression<T> Function(
      $$NotificationHistoryEntriesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$NotificationHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.notificationHistoryEntries,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$NotificationHistoryEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.notificationHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> productTagsRefs<T extends Object>(
    Expression<T> Function($$ProductTagsTableAnnotationComposer a) f,
  ) {
    final $$ProductTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productTags,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.productTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> watchLogEntriesRefs<T extends Object>(
    Expression<T> Function($$WatchLogEntriesTableAnnotationComposer a) f,
  ) {
    final $$WatchLogEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchLogEntries,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchLogEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.watchLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({
            bool priceHistoryEntriesRefs,
            bool notificationHistoryEntriesRefs,
            bool productTagsRefs,
            bool watchLogEntriesRefs,
          })
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<double> currentPrice = const Value.absent(),
                Value<double?> targetPrice = const Value.absent(),
                Value<int?> lastChecked = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> notifyOnDecrease = const Value.absent(),
                Value<bool> notifyOnIncrease = const Value.absent(),
                Value<bool> notifyOnSignificantChange = const Value.absent(),
                Value<int> significantChangePercent = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> notifyOnTargetHit = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> priceExtractionConfigJson = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<bool> isOutOfStock = const Value.absent(),
                Value<int?> outOfStockSince = const Value.absent(),
                Value<double?> pendingPrice = const Value.absent(),
                Value<int?> pendingPriceTimestamp = const Value.absent(),
                Value<int> reanchorFailureCount = const Value.absent(),
                Value<int?> lastReanchorTimestamp = const Value.absent(),
                Value<String?> failureReason = const Value.absent(),
                Value<String?> pauseReason = const Value.absent(),
                Value<int?> nextCheckAt = const Value.absent(),
                Value<int?> lastCheckStartedAt = const Value.absent(),
                Value<String> preferredFetchMode = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<String?> visualConfigJson = const Value.absent(),
                Value<int> visualDiffThreshold = const Value.absent(),
                Value<double?> lastVisualDiffPercent = const Value.absent(),
                Value<bool> isHighPriority = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                name: name,
                url: url,
                currency: currency,
                currentPrice: currentPrice,
                targetPrice: targetPrice,
                lastChecked: lastChecked,
                isActive: isActive,
                notifyOnDecrease: notifyOnDecrease,
                notifyOnIncrease: notifyOnIncrease,
                notifyOnSignificantChange: notifyOnSignificantChange,
                significantChangePercent: significantChangePercent,
                createdAt: createdAt,
                notes: notes,
                notifyOnTargetHit: notifyOnTargetHit,
                sortOrder: sortOrder,
                priceExtractionConfigJson: priceExtractionConfigJson,
                imageUrl: imageUrl,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                isOutOfStock: isOutOfStock,
                outOfStockSince: outOfStockSince,
                pendingPrice: pendingPrice,
                pendingPriceTimestamp: pendingPriceTimestamp,
                reanchorFailureCount: reanchorFailureCount,
                lastReanchorTimestamp: lastReanchorTimestamp,
                failureReason: failureReason,
                pauseReason: pauseReason,
                nextCheckAt: nextCheckAt,
                lastCheckStartedAt: lastCheckStartedAt,
                preferredFetchMode: preferredFetchMode,
                trackingMode: trackingMode,
                visualConfigJson: visualConfigJson,
                visualDiffThreshold: visualDiffThreshold,
                lastVisualDiffPercent: lastVisualDiffPercent,
                isHighPriority: isHighPriority,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String url,
                Value<String> currency = const Value.absent(),
                required double currentPrice,
                Value<double?> targetPrice = const Value.absent(),
                Value<int?> lastChecked = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> notifyOnDecrease = const Value.absent(),
                Value<bool> notifyOnIncrease = const Value.absent(),
                Value<bool> notifyOnSignificantChange = const Value.absent(),
                Value<int> significantChangePercent = const Value.absent(),
                required int createdAt,
                Value<String> notes = const Value.absent(),
                Value<bool> notifyOnTargetHit = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> priceExtractionConfigJson = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<bool> isOutOfStock = const Value.absent(),
                Value<int?> outOfStockSince = const Value.absent(),
                Value<double?> pendingPrice = const Value.absent(),
                Value<int?> pendingPriceTimestamp = const Value.absent(),
                Value<int> reanchorFailureCount = const Value.absent(),
                Value<int?> lastReanchorTimestamp = const Value.absent(),
                Value<String?> failureReason = const Value.absent(),
                Value<String?> pauseReason = const Value.absent(),
                Value<int?> nextCheckAt = const Value.absent(),
                Value<int?> lastCheckStartedAt = const Value.absent(),
                Value<String> preferredFetchMode = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<String?> visualConfigJson = const Value.absent(),
                Value<int> visualDiffThreshold = const Value.absent(),
                Value<double?> lastVisualDiffPercent = const Value.absent(),
                Value<bool> isHighPriority = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                name: name,
                url: url,
                currency: currency,
                currentPrice: currentPrice,
                targetPrice: targetPrice,
                lastChecked: lastChecked,
                isActive: isActive,
                notifyOnDecrease: notifyOnDecrease,
                notifyOnIncrease: notifyOnIncrease,
                notifyOnSignificantChange: notifyOnSignificantChange,
                significantChangePercent: significantChangePercent,
                createdAt: createdAt,
                notes: notes,
                notifyOnTargetHit: notifyOnTargetHit,
                sortOrder: sortOrder,
                priceExtractionConfigJson: priceExtractionConfigJson,
                imageUrl: imageUrl,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                isOutOfStock: isOutOfStock,
                outOfStockSince: outOfStockSince,
                pendingPrice: pendingPrice,
                pendingPriceTimestamp: pendingPriceTimestamp,
                reanchorFailureCount: reanchorFailureCount,
                lastReanchorTimestamp: lastReanchorTimestamp,
                failureReason: failureReason,
                pauseReason: pauseReason,
                nextCheckAt: nextCheckAt,
                lastCheckStartedAt: lastCheckStartedAt,
                preferredFetchMode: preferredFetchMode,
                trackingMode: trackingMode,
                visualConfigJson: visualConfigJson,
                visualDiffThreshold: visualDiffThreshold,
                lastVisualDiffPercent: lastVisualDiffPercent,
                isHighPriority: isHighPriority,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, Product>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                priceHistoryEntriesRefs = false,
                notificationHistoryEntriesRefs = false,
                productTagsRefs = false,
                watchLogEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (priceHistoryEntriesRefs) db.priceHistoryEntries,
                    if (notificationHistoryEntriesRefs)
                      db.notificationHistoryEntries,
                    if (productTagsRefs) db.productTags,
                    if (watchLogEntriesRefs) db.watchLogEntries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (priceHistoryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          PriceHistoryEntry,
                          $PriceHistoryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._priceHistoryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).priceHistoryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'productId',
                          typedResults: items,
                        ),
                      if (notificationHistoryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          NotificationHistoryEntry,
                          $NotificationHistoryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._notificationHistoryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).notificationHistoryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'productId',
                          typedResults: items,
                        ),
                      if (productTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          ProductTag,
                          $ProductTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._productTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'productId',
                          typedResults: items,
                        ),
                      if (watchLogEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Product,
                          $ProductsTable,
                          WatchLogEntry,
                          $WatchLogEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._watchLogEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).watchLogEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'productId',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({
        bool priceHistoryEntriesRefs,
        bool notificationHistoryEntriesRefs,
        bool productTagsRefs,
        bool watchLogEntriesRefs,
      })
    >;
typedef $$PriceHistoryEntriesTableCreateCompanionBuilder =
    PriceHistoryEntriesCompanion Function({
      Value<int> id,
      required int productId,
      required double price,
      required int timestamp,
      Value<String?> note,
    });
typedef $$PriceHistoryEntriesTableUpdateCompanionBuilder =
    PriceHistoryEntriesCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<double> price,
      Value<int> timestamp,
      Value<String?> note,
    });

final class $$PriceHistoryEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PriceHistoryEntriesTable,
          PriceHistoryEntry
        > {
  $$PriceHistoryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('price_history__productId__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('productId')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PriceHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $PriceHistoryEntriesTable> {
  $$PriceHistoryEntriesTableFilterComposer({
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

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $PriceHistoryEntriesTable> {
  $$PriceHistoryEntriesTableOrderingComposer({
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

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PriceHistoryEntriesTable> {
  $$PriceHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<int> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceHistoryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PriceHistoryEntriesTable,
          PriceHistoryEntry,
          $$PriceHistoryEntriesTableFilterComposer,
          $$PriceHistoryEntriesTableOrderingComposer,
          $$PriceHistoryEntriesTableAnnotationComposer,
          $$PriceHistoryEntriesTableCreateCompanionBuilder,
          $$PriceHistoryEntriesTableUpdateCompanionBuilder,
          (PriceHistoryEntry, $$PriceHistoryEntriesTableReferences),
          PriceHistoryEntry,
          PrefetchHooks Function({bool productId})
        > {
  $$PriceHistoryEntriesTableTableManager(
    _$AppDatabase db,
    $PriceHistoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriceHistoryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriceHistoryEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PriceHistoryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<int> timestamp = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => PriceHistoryEntriesCompanion(
                id: id,
                productId: productId,
                price: price,
                timestamp: timestamp,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                required double price,
                required int timestamp,
                Value<String?> note = const Value.absent(),
              }) => PriceHistoryEntriesCompanion.insert(
                id: id,
                productId: productId,
                price: price,
                timestamp: timestamp,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PriceHistoryEntriesTable, PriceHistoryEntry>(
                    table,
                  ),
                  $$PriceHistoryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$PriceHistoryEntriesTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$PriceHistoryEntriesTableReferences
                            ._productIdTable(db)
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

typedef $$PriceHistoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PriceHistoryEntriesTable,
      PriceHistoryEntry,
      $$PriceHistoryEntriesTableFilterComposer,
      $$PriceHistoryEntriesTableOrderingComposer,
      $$PriceHistoryEntriesTableAnnotationComposer,
      $$PriceHistoryEntriesTableCreateCompanionBuilder,
      $$PriceHistoryEntriesTableUpdateCompanionBuilder,
      (PriceHistoryEntry, $$PriceHistoryEntriesTableReferences),
      PriceHistoryEntry,
      PrefetchHooks Function({bool productId})
    >;
typedef $$NotificationHistoryEntriesTableCreateCompanionBuilder =
    NotificationHistoryEntriesCompanion Function({
      Value<int> id,
      required int productId,
      required String productName,
      required String productUrl,
      required double oldPrice,
      required double newPrice,
      required String currency,
      required int timestamp,
      required String changeType,
      Value<bool> isRead,
    });
typedef $$NotificationHistoryEntriesTableUpdateCompanionBuilder =
    NotificationHistoryEntriesCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<String> productName,
      Value<String> productUrl,
      Value<double> oldPrice,
      Value<double> newPrice,
      Value<String> currency,
      Value<int> timestamp,
      Value<String> changeType,
      Value<bool> isRead,
    });

final class $$NotificationHistoryEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $NotificationHistoryEntriesTable,
          NotificationHistoryEntry
        > {
  $$NotificationHistoryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('notification_history__productId__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('productId')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NotificationHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationHistoryEntriesTable> {
  $$NotificationHistoryEntriesTableFilterComposer({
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

  ColumnFilters<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productUrl => $composableBuilder(
    column: $table.productUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get oldPrice => $composableBuilder(
    column: $table.oldPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get newPrice => $composableBuilder(
    column: $table.newPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeType => $composableBuilder(
    column: $table.changeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationHistoryEntriesTable> {
  $$NotificationHistoryEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productUrl => $composableBuilder(
    column: $table.productUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get oldPrice => $composableBuilder(
    column: $table.oldPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get newPrice => $composableBuilder(
    column: $table.newPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeType => $composableBuilder(
    column: $table.changeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationHistoryEntriesTable> {
  $$NotificationHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
    column: $table.productName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productUrl => $composableBuilder(
    column: $table.productUrl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get oldPrice =>
      $composableBuilder(column: $table.oldPrice, builder: (column) => column);

  GeneratedColumn<double> get newPrice =>
      $composableBuilder(column: $table.newPrice, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get changeType => $composableBuilder(
    column: $table.changeType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationHistoryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationHistoryEntriesTable,
          NotificationHistoryEntry,
          $$NotificationHistoryEntriesTableFilterComposer,
          $$NotificationHistoryEntriesTableOrderingComposer,
          $$NotificationHistoryEntriesTableAnnotationComposer,
          $$NotificationHistoryEntriesTableCreateCompanionBuilder,
          $$NotificationHistoryEntriesTableUpdateCompanionBuilder,
          (
            NotificationHistoryEntry,
            $$NotificationHistoryEntriesTableReferences,
          ),
          NotificationHistoryEntry,
          PrefetchHooks Function({bool productId})
        > {
  $$NotificationHistoryEntriesTableTableManager(
    _$AppDatabase db,
    $NotificationHistoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationHistoryEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$NotificationHistoryEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NotificationHistoryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> productName = const Value.absent(),
                Value<String> productUrl = const Value.absent(),
                Value<double> oldPrice = const Value.absent(),
                Value<double> newPrice = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> timestamp = const Value.absent(),
                Value<String> changeType = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
              }) => NotificationHistoryEntriesCompanion(
                id: id,
                productId: productId,
                productName: productName,
                productUrl: productUrl,
                oldPrice: oldPrice,
                newPrice: newPrice,
                currency: currency,
                timestamp: timestamp,
                changeType: changeType,
                isRead: isRead,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                required String productName,
                required String productUrl,
                required double oldPrice,
                required double newPrice,
                required String currency,
                required int timestamp,
                required String changeType,
                Value<bool> isRead = const Value.absent(),
              }) => NotificationHistoryEntriesCompanion.insert(
                id: id,
                productId: productId,
                productName: productName,
                productUrl: productUrl,
                oldPrice: oldPrice,
                newPrice: newPrice,
                currency: currency,
                timestamp: timestamp,
                changeType: changeType,
                isRead: isRead,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $NotificationHistoryEntriesTable,
                    NotificationHistoryEntry
                  >(table),
                  $$NotificationHistoryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable:
                            $$NotificationHistoryEntriesTableReferences
                                ._productIdTable(db),
                        referencedColumn:
                            $$NotificationHistoryEntriesTableReferences
                                ._productIdTable(db)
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

typedef $$NotificationHistoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationHistoryEntriesTable,
      NotificationHistoryEntry,
      $$NotificationHistoryEntriesTableFilterComposer,
      $$NotificationHistoryEntriesTableOrderingComposer,
      $$NotificationHistoryEntriesTableAnnotationComposer,
      $$NotificationHistoryEntriesTableCreateCompanionBuilder,
      $$NotificationHistoryEntriesTableUpdateCompanionBuilder,
      (NotificationHistoryEntry, $$NotificationHistoryEntriesTableReferences),
      NotificationHistoryEntry,
      PrefetchHooks Function({bool productId})
    >;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  Value<int> id,
  required String name,
  required int colorArgb,
  required int createdAt,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> colorArgb,
  Value<int> createdAt,
});

final class $$TagsTableReferences
    extends BaseReferences<_$AppDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProductTagsTable, List<ProductTag>>
  _productTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.productTags,
    aliasName: 'tags__id__product_tags__tagId',
  );

  $$ProductTagsTableProcessedTableManager get productTagsRefs {
    final manager = $$ProductTagsTableTableManager(
      $_db,
      $_db.productTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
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

  ColumnFilters<int> get colorArgb => $composableBuilder(
    column: $table.colorArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productTagsRefs(
    Expression<bool> Function($$ProductTagsTableFilterComposer f) f,
  ) {
    final $$ProductTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductTagsTableFilterComposer(
            $db: $db,
            $table: $db.productTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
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

  ColumnOrderings<int> get colorArgb => $composableBuilder(
    column: $table.colorArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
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

  GeneratedColumn<int> get colorArgb =>
      $composableBuilder(column: $table.colorArgb, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> productTagsRefs<T extends Object>(
    Expression<T> Function($$ProductTagsTableAnnotationComposer a) f,
  ) {
    final $$ProductTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.productTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          Tag,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (Tag, $$TagsTableReferences),
          Tag,
          PrefetchHooks Function({bool productTagsRefs})
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorArgb = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => TagsCompanion(
                id: id,
                name: name,
                colorArgb: colorArgb,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorArgb,
                required int createdAt,
              }) => TagsCompanion.insert(
                id: id,
                name: name,
                colorArgb: colorArgb,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagsTable, Tag>(table),
                  $$TagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (productTagsRefs) db.productTags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productTagsRefs)
                    await $_getPrefetchedDataByColumns<
                      Tag,
                      $TagsTable,
                      ProductTag,
                      $ProductTagsTable
                    >(
                      currentTable: table,
                      referencedTable: $$TagsTableReferences
                          ._productTagsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TagsTableReferences(db, table, p0).productTagsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'tagId',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      Tag,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (Tag, $$TagsTableReferences),
      Tag,
      PrefetchHooks Function({bool productTagsRefs})
    >;
typedef $$ProductTagsTableCreateCompanionBuilder =
    ProductTagsCompanion Function({
      required int productId,
      required int tagId,
      Value<int> rowid,
    });
typedef $$ProductTagsTableUpdateCompanionBuilder =
    ProductTagsCompanion Function({
      Value<int> productId,
      Value<int> tagId,
      Value<int> rowid,
    });

final class $$ProductTagsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductTagsTable, ProductTag> {
  $$ProductTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('product_tags__productId__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('productId')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TagsTable _tagIdTable(_$AppDatabase db) =>
      db.tags.createAlias('product_tags__tagId__tags__id');

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tagId')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProductTagsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductTagsTable> {
  $$ProductTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductTagsTable> {
  $$ProductTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductTagsTable> {
  $$ProductTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductTagsTable,
          ProductTag,
          $$ProductTagsTableFilterComposer,
          $$ProductTagsTableOrderingComposer,
          $$ProductTagsTableAnnotationComposer,
          $$ProductTagsTableCreateCompanionBuilder,
          $$ProductTagsTableUpdateCompanionBuilder,
          (ProductTag, $$ProductTagsTableReferences),
          ProductTag,
          PrefetchHooks Function({bool productId, bool tagId})
        > {
  $$ProductTagsTableTableManager(_$AppDatabase db, $ProductTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductTagsCompanion(
                productId: productId,
                tagId: tagId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int productId,
                required int tagId,
                Value<int> rowid = const Value.absent(),
              }) => ProductTagsCompanion.insert(
                productId: productId,
                tagId: tagId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductTagsTable, ProductTag>(table),
                  $$ProductTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false, tagId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$ProductTagsTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$ProductTagsTableReferences
                            ._productIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (tagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tagId,
                        referencedTable: $$ProductTagsTableReferences
                            ._tagIdTable(db),
                        referencedColumn: $$ProductTagsTableReferences
                            ._tagIdTable(db)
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

typedef $$ProductTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductTagsTable,
      ProductTag,
      $$ProductTagsTableFilterComposer,
      $$ProductTagsTableOrderingComposer,
      $$ProductTagsTableAnnotationComposer,
      $$ProductTagsTableCreateCompanionBuilder,
      $$ProductTagsTableUpdateCompanionBuilder,
      (ProductTag, $$ProductTagsTableReferences),
      ProductTag,
      PrefetchHooks Function({bool productId, bool tagId})
    >;
typedef $$WatchLogEntriesTableCreateCompanionBuilder =
    WatchLogEntriesCompanion Function({
      Value<int> id,
      required int productId,
      required int timestamp,
      Value<int?> scheduledFor,
      required String trigger,
      required String status,
      Value<double?> previousPrice,
      Value<double?> observedPrice,
      Value<double?> deltaAmount,
      Value<double?> deltaPercent,
      Value<String?> currency,
      Value<String?> fetchMethod,
      Value<int?> durationMs,
      Value<String?> message,
    });
typedef $$WatchLogEntriesTableUpdateCompanionBuilder =
    WatchLogEntriesCompanion Function({
      Value<int> id,
      Value<int> productId,
      Value<int> timestamp,
      Value<int?> scheduledFor,
      Value<String> trigger,
      Value<String> status,
      Value<double?> previousPrice,
      Value<double?> observedPrice,
      Value<double?> deltaAmount,
      Value<double?> deltaPercent,
      Value<String?> currency,
      Value<String?> fetchMethod,
      Value<int?> durationMs,
      Value<String?> message,
    });

final class $$WatchLogEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $WatchLogEntriesTable, WatchLogEntry> {
  $$WatchLogEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('watch_logs__productId__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('productId')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WatchLogEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $WatchLogEntriesTable> {
  $$WatchLogEntriesTableFilterComposer({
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

  ColumnFilters<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get previousPrice => $composableBuilder(
    column: $table.previousPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get observedPrice => $composableBuilder(
    column: $table.observedPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deltaAmount => $composableBuilder(
    column: $table.deltaAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deltaPercent => $composableBuilder(
    column: $table.deltaPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fetchMethod => $composableBuilder(
    column: $table.fetchMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchLogEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchLogEntriesTable> {
  $$WatchLogEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get previousPrice => $composableBuilder(
    column: $table.previousPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get observedPrice => $composableBuilder(
    column: $table.observedPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deltaAmount => $composableBuilder(
    column: $table.deltaAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deltaPercent => $composableBuilder(
    column: $table.deltaPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fetchMethod => $composableBuilder(
    column: $table.fetchMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchLogEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchLogEntriesTable> {
  $$WatchLogEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trigger =>
      $composableBuilder(column: $table.trigger, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get previousPrice => $composableBuilder(
    column: $table.previousPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get observedPrice => $composableBuilder(
    column: $table.observedPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deltaAmount => $composableBuilder(
    column: $table.deltaAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deltaPercent => $composableBuilder(
    column: $table.deltaPercent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get fetchMethod => $composableBuilder(
    column: $table.fetchMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchLogEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WatchLogEntriesTable,
          WatchLogEntry,
          $$WatchLogEntriesTableFilterComposer,
          $$WatchLogEntriesTableOrderingComposer,
          $$WatchLogEntriesTableAnnotationComposer,
          $$WatchLogEntriesTableCreateCompanionBuilder,
          $$WatchLogEntriesTableUpdateCompanionBuilder,
          (WatchLogEntry, $$WatchLogEntriesTableReferences),
          WatchLogEntry,
          PrefetchHooks Function({bool productId})
        > {
  $$WatchLogEntriesTableTableManager(
    _$AppDatabase db,
    $WatchLogEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchLogEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchLogEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchLogEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int> timestamp = const Value.absent(),
                Value<int?> scheduledFor = const Value.absent(),
                Value<String> trigger = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double?> previousPrice = const Value.absent(),
                Value<double?> observedPrice = const Value.absent(),
                Value<double?> deltaAmount = const Value.absent(),
                Value<double?> deltaPercent = const Value.absent(),
                Value<String?> currency = const Value.absent(),
                Value<String?> fetchMethod = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> message = const Value.absent(),
              }) => WatchLogEntriesCompanion(
                id: id,
                productId: productId,
                timestamp: timestamp,
                scheduledFor: scheduledFor,
                trigger: trigger,
                status: status,
                previousPrice: previousPrice,
                observedPrice: observedPrice,
                deltaAmount: deltaAmount,
                deltaPercent: deltaPercent,
                currency: currency,
                fetchMethod: fetchMethod,
                durationMs: durationMs,
                message: message,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productId,
                required int timestamp,
                Value<int?> scheduledFor = const Value.absent(),
                required String trigger,
                required String status,
                Value<double?> previousPrice = const Value.absent(),
                Value<double?> observedPrice = const Value.absent(),
                Value<double?> deltaAmount = const Value.absent(),
                Value<double?> deltaPercent = const Value.absent(),
                Value<String?> currency = const Value.absent(),
                Value<String?> fetchMethod = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> message = const Value.absent(),
              }) => WatchLogEntriesCompanion.insert(
                id: id,
                productId: productId,
                timestamp: timestamp,
                scheduledFor: scheduledFor,
                trigger: trigger,
                status: status,
                previousPrice: previousPrice,
                observedPrice: observedPrice,
                deltaAmount: deltaAmount,
                deltaPercent: deltaPercent,
                currency: currency,
                fetchMethod: fetchMethod,
                durationMs: durationMs,
                message: message,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WatchLogEntriesTable, WatchLogEntry>(table),
                  $$WatchLogEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$WatchLogEntriesTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$WatchLogEntriesTableReferences
                            ._productIdTable(db)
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

typedef $$WatchLogEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WatchLogEntriesTable,
      WatchLogEntry,
      $$WatchLogEntriesTableFilterComposer,
      $$WatchLogEntriesTableOrderingComposer,
      $$WatchLogEntriesTableAnnotationComposer,
      $$WatchLogEntriesTableCreateCompanionBuilder,
      $$WatchLogEntriesTableUpdateCompanionBuilder,
      (WatchLogEntry, $$WatchLogEntriesTableReferences),
      WatchLogEntry,
      PrefetchHooks Function({bool productId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$PriceHistoryEntriesTableTableManager get priceHistoryEntries =>
      $$PriceHistoryEntriesTableTableManager(_db, _db.priceHistoryEntries);
  $$NotificationHistoryEntriesTableTableManager
  get notificationHistoryEntries =>
      $$NotificationHistoryEntriesTableTableManager(
        _db,
        _db.notificationHistoryEntries,
      );
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$ProductTagsTableTableManager get productTags =>
      $$ProductTagsTableTableManager(_db, _db.productTags);
  $$WatchLogEntriesTableTableManager get watchLogEntries =>
      $$WatchLogEntriesTableTableManager(_db, _db.watchLogEntries);
}
