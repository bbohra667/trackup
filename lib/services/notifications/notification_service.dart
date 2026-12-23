import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:trackup_native_scraper/trackup_native_scraper.dart';

import '../../core/currency/supported_currencies.dart';
import '../../core/diagnostics/diagnostic_logger.dart';
import '../../core/tracking/price_evaluation_service.dart';
import '../../core/tracking/tracking_types.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/background_status_store.dart';
import '../../data/preferences/user_preferences.dart';

/// Canonical Android notification channel group and `_v4` heads-up channels.
abstract final class NotificationChannels {
  static const String alertGroupId = 'com.trackup.app.PRICE_ALERTS';
  static const String priceDrops = 'price_drops_v4';
  static const String targetReached = 'target_reached_v4';
  static const String priceRises = 'price_rises_v4';
  static const String priceRisesHeadsUp = 'price_rises_heads_up_v4';
  static const String highPriorityAlarm = 'high_priority_alarm_v1';
  static const String visualChanges = 'visual_changes_v1';
  static const String trackingStatus = 'tracking_status';
  static const String dealsReminders = 'deals_reminders';

  static const List<String> deprecatedChannelIds = [
    'price_drops_v2',
    'target_reached_v2',
    'price_rises_v2',
    'price_drops_v3',
    'target_reached_v3',
    'price_rises_v3',
    'price_rises_heads_up_v3',
  ];

  static const int inboxSummaryId = 77777;
  static const int summaryThreshold = 6;
}

/// Manages local notification initialization, Android `_v3` heads-up channels,
/// iOS banner/`timeSensitive` presentation, quiet hours, and `InboxStyle` grouping.
class NotificationService {
  NotificationService({
    FlutterLocalNotificationsPlugin? plugin,
    BackgroundStatusStore? statusStore,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
       _statusStore = statusStore ?? BackgroundStatusStore();

  final FlutterLocalNotificationsPlugin _plugin;
  final BackgroundStatusStore _statusStore;
  final List<String> _recentAlertLines = <String>[];
  bool _initialized = false;
  String _androidIcon = 'ic_stat_trackup';

  Future<void> initialize({void Function(NotificationResponse)? onTap}) async {
    if (_initialized || kIsWeb) return;
    try {
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      try {
        await _plugin.initialize(
          settings: const InitializationSettings(
            android: AndroidInitializationSettings('ic_stat_trackup'),
            iOS: darwinSettings,
          ),
          onDidReceiveNotificationResponse: onTap,
        );
        _androidIcon = 'ic_stat_trackup';
      } catch (err) {
        debugPrint(
          'NotificationService: custom icon init failed ($err); falling back to @mipmap/ic_launcher',
        );
        _androidIcon = '@mipmap/ic_launcher';
        await _plugin.initialize(
          settings: const InitializationSettings(
            android: AndroidInitializationSettings('@mipmap/ic_launcher'),
            iOS: darwinSettings,
          ),
          onDidReceiveNotificationResponse: onTap,
        );
      }

      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (androidPlugin != null) {
        for (final oldId in NotificationChannels.deprecatedChannelIds) {
          try {
            await androidPlugin.deleteNotificationChannel(channelId: oldId);
          } catch (_) {}
        }

        await androidPlugin.createNotificationChannelGroup(
          const AndroidNotificationChannelGroup(
            NotificationChannels.alertGroupId,
            'Price Alerts',
          ),
        );
        for (final channel in const [
          AndroidNotificationChannel(
            NotificationChannels.priceDrops,
            'Price Drops',
            description: 'Heads-up alerts when tracked prices drop',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            enableLights: true,
            showBadge: true,
            audioAttributesUsage: AudioAttributesUsage.notification,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.targetReached,
            'Target Reached',
            description:
                'Priority alerts when products reach your target price',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            enableLights: true,
            showBadge: true,
            audioAttributesUsage: AudioAttributesUsage.notification,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.priceRises,
            'Price Increases',
            description: 'Quiet alerts when tracked prices rise',
            importance: Importance.defaultImportance,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.priceRisesHeadsUp,
            'Price Increases (Heads-Up)',
            description: 'Heads-up banners when tracked prices rise',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            enableLights: true,
            showBadge: true,
            audioAttributesUsage: AudioAttributesUsage.notification,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.highPriorityAlarm,
            'High-Priority Alarms',
            description: 'Alarm-style alerts for high-priority items',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            enableLights: true,
            showBadge: true,
            audioAttributesUsage: AudioAttributesUsage.alarm,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.visualChanges,
            'Visual Page Changes',
            description: 'Alerts when tracked webpage screenshots change',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
            enableLights: true,
            showBadge: true,
            audioAttributesUsage: AudioAttributesUsage.notification,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.trackingStatus,
            'Tracking Status',
            description: 'Background check sync & watchlist notices',
            importance: Importance.defaultImportance,
          ),
          AndroidNotificationChannel(
            NotificationChannels.dealsReminders,
            'Seasonal Deal Reminders',
            description: 'Annual deal tracking reminders',
            importance: Importance.defaultImportance,
          ),
        ]) {
          await androidPlugin.createNotificationChannel(channel);
        }
      }
      _initialized = true;
    } catch (err, st) {
      debugPrint('NotificationService.initialize failed: $err\n$st');
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'error',
        message: 'Notification service initialization failed',
        detail: err.toString(),
      );
    }
  }

  /// Requests OS notification permissions on Android 13+ and iOS.
  Future<bool> requestPermissions() async {
    if (kIsWeb) return false;
    await initialize();
    try {
      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (androidPlugin != null) {
        return (await androidPlugin.requestNotificationsPermission()) ?? false;
      }
      final iosPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (iosPlugin != null) {
        return (await iosPlugin.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            )) ??
            false;
      }
    } catch (_) {}
    return false;
  }

  Future<void> showPriceAlert({
    required Product product,
    required double oldPrice,
    required double newPrice,
    required String changeType,
    required UserPreferences prefs,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final isAlarm = product.isHighPriority;
    final allowAlarmInQuietHours = isAlarm
        ? await _statusStore.getAllowHighPriorityAlarmsInQuietHours()
        : false;
    if (!allowAlarmInQuietHours &&
        PriceEvaluationService.isWithinQuietHours(
          timestamp,
          enabled: prefs.quietHoursEnabled,
          startHour: prefs.quietHoursStart,
          endHour: prefs.quietHoursEnd,
        )) {
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'info',
        productId: product.id,
        message: 'Skipped notification due to quiet hours',
        detail:
            'changeType=$changeType alarm=$isAlarm window=${prefs.quietHoursStart}-${prefs.quietHoursEnd}',
      );
      return;
    }

    await initialize();
    if (!_initialized) {
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'error',
        productId: product.id,
        message: 'Dropped notification because NotificationService was uninitialized',
      );
      return;
    }

    final oldFormatted = SupportedCurrencies.formatPrice(
      oldPrice,
      product.currency,
    );
    final newFormatted = SupportedCurrencies.formatPrice(
      newPrice,
      product.currency,
    );
    final deltaPct = oldPrice > 0
        ? (((newPrice - oldPrice) / oldPrice) * 100.0)
        : 0.0;
    final pctLabel =
        ' (${deltaPct >= 0 ? '+' : ''}${deltaPct.toStringAsFixed(1)}%)';

    final riseHeadsUp = changeType == AlertChangeType.rise
        ? await _statusStore.getHeadsUpForPriceRises()
        : false;

    final (channelId, channelName, headline, isHeadsUp) = isAlarm
        ? (
            NotificationChannels.highPriorityAlarm,
            'High-Priority Alarms',
            switch (changeType) {
              AlertChangeType.target => 'ALARM · Target hit: ${product.name}',
              AlertChangeType.rise => 'ALARM · Price rose: ${product.name}',
              _ => 'ALARM · Price dropped: ${product.name}',
            },
            true,
          )
        : switch (changeType) {
            AlertChangeType.target => (
              NotificationChannels.targetReached,
              'Target Reached',
              'Target hit: ${product.name}',
              true,
            ),
            AlertChangeType.rise => (
              riseHeadsUp
                  ? NotificationChannels.priceRisesHeadsUp
                  : NotificationChannels.priceRises,
              riseHeadsUp ? 'Price Increases (Heads-Up)' : 'Price Increases',
              'Price rose: ${product.name}',
              riseHeadsUp,
            ),
            _ => (
              NotificationChannels.priceDrops,
              'Price Drops',
              'Price dropped: ${product.name}',
              true,
            ),
          };

    final body = '$oldFormatted -> $newFormatted$pctLabel';
    _recentAlertLines.add('${product.name}: $oldFormatted -> $newFormatted');
    if (_recentAlertLines.length > 10) {
      _recentAlertLines.removeAt(0);
    }

    final useGroupSummary =
        !isAlarm &&
        _recentAlertLines.length >= NotificationChannels.summaryThreshold;
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        icon: _androidIcon,
        importance: isHeadsUp ? Importance.max : Importance.defaultImportance,
        priority: isHeadsUp ? Priority.max : Priority.defaultPriority,
        playSound: isHeadsUp,
        enableVibration: isHeadsUp,
        vibrationPattern: isAlarm
            ? Int64List.fromList([0, 600, 250, 600, 250, 600])
            : null,
        fullScreenIntent: isAlarm,
        audioAttributesUsage: isAlarm
            ? AudioAttributesUsage.alarm
            : AudioAttributesUsage.notification,
        enableLights: isHeadsUp,
        onlyAlertOnce: false,
        autoCancel: true,
        ticker: isHeadsUp ? headline : null,
        channelAction: AndroidNotificationChannelAction.createIfNotExists,
        visibility: NotificationVisibility.public,
        category: isAlarm
            ? AndroidNotificationCategory.alarm
            : AndroidNotificationCategory.reminder,
        groupAlertBehavior: useGroupSummary
            ? GroupAlertBehavior.children
            : GroupAlertBehavior.all,
        styleInformation: BigTextStyleInformation(
          body,
          contentTitle: headline,
          summaryText: channelName,
        ),
        groupKey: useGroupSummary ? NotificationChannels.alertGroupId : null,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: isHeadsUp,
        presentBadge: true,
        interruptionLevel: (isAlarm || changeType == AlertChangeType.target)
            ? InterruptionLevel.timeSensitive
            : InterruptionLevel.active,
      ),
    );

    var notificationId =
        ((product.id * 100003) ^ (timestamp.millisecondsSinceEpoch ~/ 1000)) &
        0x7fffffff;
    if (notificationId == NotificationChannels.inboxSummaryId) {
      notificationId += 1;
    }

    try {
      var shownViaFullScreenAlarm = false;
      if (isAlarm &&
          !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.android) {
        try {
          shownViaFullScreenAlarm =
              await TrackUpNativeScraper.triggerFullScreenAlarm(
                notificationId: notificationId,
                productId: product.id,
                title: headline,
                body: body,
              );
        } on MissingPluginException {
          shownViaFullScreenAlarm = false;
        } on PlatformException {
          shownViaFullScreenAlarm = false;
        }
      }
      if (!shownViaFullScreenAlarm) {
        await _plugin.show(
          id: notificationId,
          title: headline,
          body: body,
          notificationDetails: details,
          payload: product.id.toString(),
        );
      }
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'info',
        productId: product.id,
        message: 'Dispatched $changeType alert ($channelId)',
        detail: 'id=$notificationId headsUp=$isHeadsUp $body',
      );
    } catch (err) {
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'error',
        productId: product.id,
        message: 'Failed to display $changeType alert',
        detail: err.toString(),
      );
      rethrow;
    }

    if (_recentAlertLines.length >= NotificationChannels.summaryThreshold) {
      final summaryDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          NotificationChannels.priceDrops,
          'Price Drops',
          icon: _androidIcon,
          groupKey: NotificationChannels.alertGroupId,
          setAsGroupSummary: true,
          groupAlertBehavior: GroupAlertBehavior.children,
          channelAction: AndroidNotificationChannelAction.createIfNotExists,
          styleInformation: InboxStyleInformation(
            _recentAlertLines,
            contentTitle: '${_recentAlertLines.length} price alerts',
            summaryText: 'TrackUp Price Alerts',
          ),
        ),
      );
      await _plugin.show(
        id: NotificationChannels.inboxSummaryId,
        title: '${_recentAlertLines.length} price alerts',
        body: _recentAlertLines.last,
        notificationDetails: summaryDetails,
      );
    }
  }

  /// Dispatches a visual screenshot change alert, routing through the
  /// alarm-stream channel when [product.isHighPriority] while respecting Quiet Hours.
  Future<void> showVisualChangeAlert({
    required Product product,
    required double diffPercent,
    required int thresholdPercent,
    required UserPreferences prefs,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final isAlarm = product.isHighPriority;
    final allowAlarmInQuietHours = isAlarm
        ? await _statusStore.getAllowHighPriorityAlarmsInQuietHours()
        : false;
    if (!allowAlarmInQuietHours &&
        PriceEvaluationService.isWithinQuietHours(
          timestamp,
          enabled: prefs.quietHoursEnabled,
          startHour: prefs.quietHoursStart,
          endHour: prefs.quietHoursEnd,
        )) {
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'info',
        productId: product.id,
        message: 'Skipped visual change notification due to quiet hours',
        detail:
            'diff=${diffPercent.toStringAsFixed(1)}% alarm=$isAlarm window=${prefs.quietHoursStart}-${prefs.quietHoursEnd}',
      );
      return;
    }

    await initialize();
    if (!_initialized) {
      await DiagnosticLogger.record(
        category: 'notifications',
        level: 'error',
        productId: product.id,
        message: 'Dropped visual notification because NotificationService was uninitialized',
      );
      return;
    }

    final channelId = isAlarm
        ? NotificationChannels.highPriorityAlarm
        : NotificationChannels.visualChanges;
    final channelName = isAlarm
        ? 'High-Priority Alarms'
        : 'Visual Page Changes';
    final headline = isAlarm
        ? 'ALARM · Visual change: ${product.name}'
        : 'Visual change: ${product.name}';
    final body =
        'Page changed by ${diffPercent.toStringAsFixed(1)}% (threshold $thresholdPercent%)';

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        icon: _androidIcon,
        importance: Importance.max,
        priority: Priority.max,
        playSound: true,
        enableVibration: true,
        vibrationPattern: isAlarm
            ? Int64List.fromList([0, 600, 250, 600, 250, 600])
            : null,
        fullScreenIntent: isAlarm,
        audioAttributesUsage: isAlarm
            ? AudioAttributesUsage.alarm
            : AudioAttributesUsage.notification,
        enableLights: true,
        onlyAlertOnce: false,
        autoCancel: true,
        ticker: headline,
        channelAction: AndroidNotificationChannelAction.createIfNotExists,
        visibility: NotificationVisibility.public,
        category: isAlarm
            ? AndroidNotificationCategory.alarm
            : AndroidNotificationCategory.reminder,
        styleInformation: BigTextStyleInformation(
          body,
          contentTitle: headline,
          summaryText: channelName,
        ),
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: true,
        presentBadge: true,
        interruptionLevel: isAlarm
            ? InterruptionLevel.timeSensitive
            : InterruptionLevel.active,
      ),
    );

    var notificationId =
        ((product.id * 100019) ^ (timestamp.millisecondsSinceEpoch ~/ 1000)) &
        0x7fffffff;
    if (notificationId == NotificationChannels.inboxSummaryId) {
      notificationId += 1;
    }

    var shownViaFullScreenAlarm = false;
    if (isAlarm && !kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        shownViaFullScreenAlarm =
            await TrackUpNativeScraper.triggerFullScreenAlarm(
              notificationId: notificationId,
              productId: product.id,
              title: headline,
              body: body,
            );
      } on MissingPluginException {
        shownViaFullScreenAlarm = false;
      } on PlatformException {
        shownViaFullScreenAlarm = false;
      }
    }
    if (!shownViaFullScreenAlarm) {
      await _plugin.show(
        id: notificationId,
        title: headline,
        body: body,
        notificationDetails: details,
        payload: product.id.toString(),
      );
    }
    await DiagnosticLogger.record(
      category: 'notifications',
      level: 'info',
      productId: product.id,
      message: 'Dispatched VISUAL_CHANGE alert ($channelId)',
      detail: 'id=$notificationId alarm=$isAlarm $body',
    );
  }

  /// Sends an immediate heads-up sample notification bypassing quiet hours so
  /// users can verify floating banner presentation on their device.
  Future<void> showTestHeadsUpAlert({required UserPreferences prefs}) async {
    await initialize();
    if (!_initialized) return;

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    var notificationId = (nowMs ~/ 100) & 0x7fffffff;
    if (notificationId == NotificationChannels.inboxSummaryId) {
      notificationId += 1;
    }

    final oldFmt = SupportedCurrencies.formatPrice(19999, prefs.currencyCode);
    final newFmt = SupportedCurrencies.formatPrice(14999, prefs.currencyCode);
    const headline = 'Price dropped: Sample Deal';
    final body = '$oldFmt -> $newFmt (-25.0%)';

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.priceDrops,
        'Price Drops',
        icon: _androidIcon,
        importance: Importance.max,
        priority: Priority.max,
        playSound: true,
        enableVibration: true,
        enableLights: true,
        onlyAlertOnce: false,
        autoCancel: true,
        ticker: headline,
        channelAction: AndroidNotificationChannelAction.createIfNotExists,
        visibility: NotificationVisibility.public,
        category: AndroidNotificationCategory.reminder,
        styleInformation: BigTextStyleInformation(
          body,
          contentTitle: headline,
          summaryText: 'Price Drops',
        ),
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: true,
        presentBadge: true,
        interruptionLevel: InterruptionLevel.active,
      ),
    );

    await _plugin.show(
      id: notificationId,
      title: headline,
      body: body,
      notificationDetails: details,
    );
  }
}
