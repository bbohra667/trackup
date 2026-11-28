import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/price_evaluation_service.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

/// Canonical Android notification channel group and 5 channels.
abstract final class NotificationChannels {
  static const String alertGroupId = 'com.trackup.app.PRICE_ALERTS';
  static const String priceDrops = 'price_drops_v2';
  static const String targetReached = 'target_reached_v2';
  static const String priceRises = 'price_rises_v2';
  static const String trackingStatus = 'tracking_status';
  static const String dealsReminders = 'deals_reminders';

  static const int inboxSummaryId = 77777;
  static const int summaryThreshold = 6;
}

/// Manages local notification initialization, 5 Android channels, quiet hours,
/// and >= 6 active alert InboxStyle grouping.
class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  final List<String> _recentAlertLines = <String>[];
  bool _initialized = false;

  Future<void> initialize({void Function(NotificationResponse)? onTap}) async {
    if (_initialized || kIsWeb) return;
    try {
      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      );
      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: onTap,
      );

      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (androidPlugin != null) {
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
            description: 'Notifications when tracked prices drop',
            importance: Importance.high,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.targetReached,
            'Target Reached',
            description: 'Notifications when products reach your target price',
            importance: Importance.high,
            groupId: NotificationChannels.alertGroupId,
          ),
          AndroidNotificationChannel(
            NotificationChannels.priceRises,
            'Price Increases',
            description: 'Optional alerts when tracked prices rise',
            importance: Importance.defaultImportance,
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
    } catch (_) {
      // Safe fallback in headless unit test environments.
    }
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
    if (PriceEvaluationService.isWithinQuietHours(
      timestamp,
      enabled: prefs.quietHoursEnabled,
      startHour: prefs.quietHoursStart,
      endHour: prefs.quietHoursEnd,
    )) {
      return;
    }

    await initialize();
    if (!_initialized) return;

    final oldFormatted = SupportedCurrencies.formatPrice(
      oldPrice,
      product.currency,
    );
    final newFormatted = SupportedCurrencies.formatPrice(
      newPrice,
      product.currency,
    );

    final (channelId, channelName, headline) = switch (changeType) {
      'TARGET' => (
        NotificationChannels.targetReached,
        'Target Reached',
        'Target hit: ${product.name}',
      ),
      'RISE' => (
        NotificationChannels.priceRises,
        'Price Increases',
        'Price rose: ${product.name}',
      ),
      _ => (
        NotificationChannels.priceDrops,
        'Price Drops',
        'Price dropped: ${product.name}',
      ),
    };

    final body = '$oldFormatted -> $newFormatted';
    _recentAlertLines.add('${product.name}: $body');
    if (_recentAlertLines.length > 10) {
      _recentAlertLines.removeAt(0);
    }

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        importance: changeType == 'RISE'
            ? Importance.defaultImportance
            : Importance.high,
        priority: changeType == 'RISE'
            ? Priority.defaultPriority
            : Priority.high,
        groupKey: NotificationChannels.alertGroupId,
      ),
      iOS: const DarwinNotificationDetails(),
    );

    await _plugin.show(
      id: product.id,
      title: headline,
      body: body,
      notificationDetails: details,
      payload: product.id.toString(),
    );

    if (_recentAlertLines.length >= NotificationChannels.summaryThreshold) {
      final summaryDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          NotificationChannels.priceDrops,
          'Price Drops',
          groupKey: NotificationChannels.alertGroupId,
          setAsGroupSummary: true,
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
}
