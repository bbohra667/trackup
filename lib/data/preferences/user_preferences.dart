import 'dart:convert';

import 'package:material_ui/material_ui.dart';

/// All 42 persistent preference keys aligned with the core app schema.
abstract final class PreferenceKeys {
  static const checkIntervalMinutes = 'check_interval_minutes';
  static const currencyCode = 'currency_code';
  static const notifyOnDecrease = 'notify_on_decrease';
  static const notifyOnIncrease = 'notify_on_increase';
  static const notifyOnSignificantChange = 'notify_on_significant_change';
  static const significantChangePercent = 'significant_change_percent';
  static const useDesktopMode = 'use_desktop_mode';
  static const themeMode = 'theme_mode';
  static const useDynamicColors = 'use_dynamic_colors';
  static const accentColor = 'accent_color';
  static const hasSeenWelcomeTooltip = 'has_seen_welcome_tooltip';
  static const hasSeenAddProductTooltip = 'has_seen_add_product_tooltip';
  static const hasSeenWebviewTooltip = 'has_seen_webview_tooltip';
  static const hasSeenStatsTooltip = 'has_seen_stats_tooltip';
  static const hasCompletedOnboarding = 'has_completed_onboarding';
  static const hasRequestedNotificationPermission =
      'has_requested_notification_permission';
  static const isPremium = 'is_premium';
  static const premiumExpirationDate = 'premium_expiration_date';
  static const hasSeenPaywall = 'has_seen_paywall';
  static const productAddCount = 'product_add_count';
  static const launchPaywallLastShown = 'launch_paywall_last_shown';
  static const firstProductPaywallState = 'first_product_paywall_state';
  static const blackFridayReminderYear = 'black_friday_reminder_year';
  static const temporaryProductSlots = 'temporary_product_slots';
  static const temporaryProductSlotsExpiry = 'temporary_product_slots_expiry';
  static const lastTemporarySlotsGrantTimestamp =
      'last_temporary_slots_grant_timestamp';
  static const lastPremiumTrialTimestamp = 'last_premium_trial_timestamp';
  static const premiumTrialExpiry = 'premium_trial_expiry';
  static const perProductFasterIntervals = 'per_product_faster_intervals';
  static const lastInstantCheckDate = 'last_instant_check_date';
  static const instantCheckUsedToday = 'instant_check_used_today';
  static const sortOption = 'sort_option';
  static const lastReviewPromptTimestamp = 'last_review_prompt_timestamp';
  static const reviewPromptsThisMonth = 'review_prompts_this_month';
  static const reviewMonthYear = 'review_month_year';
  static const productsSavedSinceLastReview =
      'products_saved_since_last_review';
  static const appOpenCount = 'app_open_count';
  static const firstOpenDate = 'first_open_date';
  static const notifyOnTargetHit = 'notify_on_target_hit';
  static const quietHoursEnabled = 'quiet_hours_enabled';
  static const quietHoursStart = 'quiet_hours_start';
  static const quietHoursEnd = 'quiet_hours_end';

  static const List<String> all = [
    checkIntervalMinutes,
    currencyCode,
    notifyOnDecrease,
    notifyOnIncrease,
    notifyOnSignificantChange,
    significantChangePercent,
    useDesktopMode,
    themeMode,
    useDynamicColors,
    accentColor,
    hasSeenWelcomeTooltip,
    hasSeenAddProductTooltip,
    hasSeenWebviewTooltip,
    hasSeenStatsTooltip,
    hasCompletedOnboarding,
    hasRequestedNotificationPermission,
    isPremium,
    premiumExpirationDate,
    hasSeenPaywall,
    productAddCount,
    launchPaywallLastShown,
    firstProductPaywallState,
    blackFridayReminderYear,
    temporaryProductSlots,
    temporaryProductSlotsExpiry,
    lastTemporarySlotsGrantTimestamp,
    lastPremiumTrialTimestamp,
    premiumTrialExpiry,
    perProductFasterIntervals,
    lastInstantCheckDate,
    instantCheckUsedToday,
    sortOption,
    lastReviewPromptTimestamp,
    reviewPromptsThisMonth,
    reviewMonthYear,
    productsSavedSinceLastReview,
    appOpenCount,
    firstOpenDate,
    notifyOnTargetHit,
    quietHoursEnabled,
    quietHoursStart,
    quietHoursEnd,
  ];
}

/// Immutable snapshot of user preferences hydrated from [PreferenceKeys].
@immutable
class UserPreferences {
  const UserPreferences({
    this.checkIntervalMinutes = 60,
    this.currencyCode = 'USD',
    this.notifyOnDecrease = true,
    this.notifyOnIncrease = false,
    this.notifyOnSignificantChange = false,
    this.significantChangePercent = 5,
    this.useDesktopMode = false,
    this.themeMode = 'SYSTEM',
    this.useDynamicColors = false,
    this.accentColor = 'red',
    this.hasSeenWelcomeTooltip = false,
    this.hasSeenAddProductTooltip = false,
    this.hasSeenWebviewTooltip = false,
    this.hasSeenStatsTooltip = false,
    this.hasCompletedOnboarding = false,
    this.hasRequestedNotificationPermission = false,
    this.isPremium = false,
    this.premiumExpirationDate,
    this.hasSeenPaywall = false,
    this.productAddCount = 0,
    this.launchPaywallLastShown = 0,
    this.firstProductPaywallState = '{}',
    this.blackFridayReminderYear = 0,
    this.temporaryProductSlots = 0,
    this.temporaryProductSlotsExpiry = 0,
    this.lastTemporarySlotsGrantTimestamp = 0,
    this.lastPremiumTrialTimestamp = 0,
    this.premiumTrialExpiry = 0,
    this.perProductFasterIntervals = '{}',
    this.lastInstantCheckDate = 0,
    this.instantCheckUsedToday = false,
    this.sortOption = 'DATE_ADDED_NEWEST',
    this.lastReviewPromptTimestamp = 0,
    this.reviewPromptsThisMonth = 0,
    this.reviewMonthYear = '',
    this.productsSavedSinceLastReview = 0,
    this.appOpenCount = 0,
    this.firstOpenDate = 0,
    this.notifyOnTargetHit = false,
    this.quietHoursEnabled = false,
    this.quietHoursStart = 22,
    this.quietHoursEnd = 8,
    this.debugCheckIntervalSeconds = 0,
  });

  final int checkIntervalMinutes;
  final String currencyCode;
  final bool notifyOnDecrease;
  final bool notifyOnIncrease;
  final bool notifyOnSignificantChange;
  final int significantChangePercent;
  final bool useDesktopMode;
  final String themeMode;
  final bool useDynamicColors;
  final String accentColor;
  final bool hasSeenWelcomeTooltip;
  final bool hasSeenAddProductTooltip;
  final bool hasSeenWebviewTooltip;
  final bool hasSeenStatsTooltip;
  final bool hasCompletedOnboarding;
  final bool hasRequestedNotificationPermission;
  final bool isPremium;
  final int? premiumExpirationDate;
  final bool hasSeenPaywall;
  final int productAddCount;
  final int launchPaywallLastShown;
  final String firstProductPaywallState;
  final int blackFridayReminderYear;
  final int temporaryProductSlots;
  final int temporaryProductSlotsExpiry;
  final int lastTemporarySlotsGrantTimestamp;
  final int lastPremiumTrialTimestamp;
  final int premiumTrialExpiry;
  final String perProductFasterIntervals;
  final int lastInstantCheckDate;
  final bool instantCheckUsedToday;
  final String sortOption;
  final int lastReviewPromptTimestamp;
  final int reviewPromptsThisMonth;
  final String reviewMonthYear;
  final int productsSavedSinceLastReview;
  final int appOpenCount;
  final int firstOpenDate;
  final bool notifyOnTargetHit;
  final bool quietHoursEnabled;
  final int quietHoursStart;
  final int quietHoursEnd;
  final int debugCheckIntervalSeconds;

  ThemeMode get materialThemeMode => switch (themeMode.toUpperCase()) {
    'LIGHT' => ThemeMode.light,
    'DARK' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  int? customIntervalFor(int productId) {
    try {
      final decoded = jsonDecode(perProductFasterIntervals);
      if (decoded is Map) {
        final raw = decoded[productId.toString()];
        if (raw is num && raw.toInt() >= 15) {
          return raw.toInt();
        }
      }
    } catch (_) {}
    return null;
  }

  int effectiveIntervalMinutesFor(int productId) =>
      customIntervalFor(productId) ?? checkIntervalMinutes;

  /// Effective check interval accounting for optional developer test acceleration.
  Duration effectiveIntervalDurationFor(int productId) {
    if (debugCheckIntervalSeconds > 0) {
      return Duration(seconds: debugCheckIntervalSeconds);
    }
    return Duration(minutes: effectiveIntervalMinutesFor(productId));
  }

  UserPreferences copyWith({
    int? checkIntervalMinutes,
    String? currencyCode,
    bool? notifyOnDecrease,
    bool? notifyOnIncrease,
    bool? notifyOnSignificantChange,
    int? significantChangePercent,
    bool? useDesktopMode,
    String? themeMode,
    bool? useDynamicColors,
    String? accentColor,
    bool? hasSeenWelcomeTooltip,
    bool? hasSeenAddProductTooltip,
    bool? hasSeenWebviewTooltip,
    bool? hasSeenStatsTooltip,
    bool? hasCompletedOnboarding,
    bool? hasRequestedNotificationPermission,
    bool? isPremium,
    int? premiumExpirationDate,
    bool clearPremiumExpirationDate = false,
    bool? hasSeenPaywall,
    int? productAddCount,
    int? launchPaywallLastShown,
    String? firstProductPaywallState,
    int? blackFridayReminderYear,
    int? temporaryProductSlots,
    int? temporaryProductSlotsExpiry,
    int? lastTemporarySlotsGrantTimestamp,
    int? lastPremiumTrialTimestamp,
    int? premiumTrialExpiry,
    String? perProductFasterIntervals,
    int? lastInstantCheckDate,
    bool? instantCheckUsedToday,
    String? sortOption,
    int? lastReviewPromptTimestamp,
    int? reviewPromptsThisMonth,
    String? reviewMonthYear,
    int? productsSavedSinceLastReview,
    int? appOpenCount,
    int? firstOpenDate,
    bool? notifyOnTargetHit,
    bool? quietHoursEnabled,
    int? quietHoursStart,
    int? quietHoursEnd,
    int? debugCheckIntervalSeconds,
  }) {
    return UserPreferences(
      checkIntervalMinutes: checkIntervalMinutes ?? this.checkIntervalMinutes,
      currencyCode: currencyCode ?? this.currencyCode,
      notifyOnDecrease: notifyOnDecrease ?? this.notifyOnDecrease,
      notifyOnIncrease: notifyOnIncrease ?? this.notifyOnIncrease,
      notifyOnSignificantChange:
          notifyOnSignificantChange ?? this.notifyOnSignificantChange,
      significantChangePercent:
          significantChangePercent ?? this.significantChangePercent,
      useDesktopMode: useDesktopMode ?? this.useDesktopMode,
      themeMode: themeMode ?? this.themeMode,
      useDynamicColors: useDynamicColors ?? this.useDynamicColors,
      accentColor: accentColor ?? this.accentColor,
      hasSeenWelcomeTooltip:
          hasSeenWelcomeTooltip ?? this.hasSeenWelcomeTooltip,
      hasSeenAddProductTooltip:
          hasSeenAddProductTooltip ?? this.hasSeenAddProductTooltip,
      hasSeenWebviewTooltip:
          hasSeenWebviewTooltip ?? this.hasSeenWebviewTooltip,
      hasSeenStatsTooltip: hasSeenStatsTooltip ?? this.hasSeenStatsTooltip,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      hasRequestedNotificationPermission:
          hasRequestedNotificationPermission ??
          this.hasRequestedNotificationPermission,
      isPremium: isPremium ?? this.isPremium,
      premiumExpirationDate: clearPremiumExpirationDate
          ? null
          : (premiumExpirationDate ?? this.premiumExpirationDate),
      hasSeenPaywall: hasSeenPaywall ?? this.hasSeenPaywall,
      productAddCount: productAddCount ?? this.productAddCount,
      launchPaywallLastShown:
          launchPaywallLastShown ?? this.launchPaywallLastShown,
      firstProductPaywallState:
          firstProductPaywallState ?? this.firstProductPaywallState,
      blackFridayReminderYear:
          blackFridayReminderYear ?? this.blackFridayReminderYear,
      temporaryProductSlots:
          temporaryProductSlots ?? this.temporaryProductSlots,
      temporaryProductSlotsExpiry:
          temporaryProductSlotsExpiry ?? this.temporaryProductSlotsExpiry,
      lastTemporarySlotsGrantTimestamp:
          lastTemporarySlotsGrantTimestamp ??
          this.lastTemporarySlotsGrantTimestamp,
      lastPremiumTrialTimestamp:
          lastPremiumTrialTimestamp ?? this.lastPremiumTrialTimestamp,
      premiumTrialExpiry: premiumTrialExpiry ?? this.premiumTrialExpiry,
      perProductFasterIntervals:
          perProductFasterIntervals ?? this.perProductFasterIntervals,
      lastInstantCheckDate: lastInstantCheckDate ?? this.lastInstantCheckDate,
      instantCheckUsedToday:
          instantCheckUsedToday ?? this.instantCheckUsedToday,
      sortOption: sortOption ?? this.sortOption,
      lastReviewPromptTimestamp:
          lastReviewPromptTimestamp ?? this.lastReviewPromptTimestamp,
      reviewPromptsThisMonth:
          reviewPromptsThisMonth ?? this.reviewPromptsThisMonth,
      reviewMonthYear: reviewMonthYear ?? this.reviewMonthYear,
      productsSavedSinceLastReview:
          productsSavedSinceLastReview ?? this.productsSavedSinceLastReview,
      appOpenCount: appOpenCount ?? this.appOpenCount,
      firstOpenDate: firstOpenDate ?? this.firstOpenDate,
      notifyOnTargetHit: notifyOnTargetHit ?? this.notifyOnTargetHit,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietHoursStart: quietHoursStart ?? this.quietHoursStart,
      quietHoursEnd: quietHoursEnd ?? this.quietHoursEnd,
      debugCheckIntervalSeconds:
          debugCheckIntervalSeconds ?? this.debugCheckIntervalSeconds,
    );
  }
}
