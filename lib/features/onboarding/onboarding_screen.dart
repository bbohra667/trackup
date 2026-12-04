import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../i18n/strings.g.dart';
import '../../i18n/supported_languages.dart';
import '../shared/language_picker_sheet.dart';

enum _OnboardingSlideKind {
  language,
  privateDesign,
  picker,
  charts,
  alerts,
  openSource,
  notifications,
  battery,
}

/// Full Material 3 Expressive onboarding walkthrough showcasing custom
/// illustrations, spring dot indicators, notification & battery permission setup,
/// Skip, and Get Started actions.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const MethodChannel _platformChannel = MethodChannel(
    'com.trackup.app/platform_settings',
  );

  final _pageController = PageController();
  int _pageIndex = 0;
  bool _notificationGranted = false;
  bool _batteryUnrestricted = false;
  AppLifecycleListener? _lifecycleListener;

  bool get _isMobilePlatform {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: _refreshPermissionStatuses,
    );
    unawaited(_refreshPermissionStatuses());
  }

  @override
  void dispose() {
    _pageController.dispose();
    _lifecycleListener?.dispose();
    super.dispose();
  }

  Future<void> _refreshPermissionStatuses() async {
    if (!_isMobilePlatform) return;
    try {
      final notif = await Permission.notification.status;
      var battery = true;
      if (defaultTargetPlatform == TargetPlatform.android) {
        try {
          battery =
              await _platformChannel.invokeMethod<bool>(
                'isIgnoringBatteryOptimizations',
              ) ??
              false;
        } catch (_) {
          battery = false;
        }
      }
      if (mounted) {
        setState(() {
          _notificationGranted = notif.isGranted;
          _batteryUnrestricted = battery;
        });
      }
    } catch (_) {
      // Ignore missing platform bindings in widget tests.
    }
  }

  Future<void> _requestNotification() async {
    if (!_isMobilePlatform) return;
    try {
      await ref.read(notificationServiceProvider).requestPermissions();
      final next = await Permission.notification.request();
      if (mounted) {
        setState(() => _notificationGranted = next.isGranted);
      }
      if (next.isPermanentlyDenied) {
        await openAppSettings();
      }
    } catch (_) {}
  }

  Future<void> _openBatterySettings() async {
    if (!_isMobilePlatform) return;
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        await _platformChannel.invokeMethod<bool>(
          'openBatteryOptimizationSettings',
        );
        return;
      }
      await openAppSettings();
    } catch (_) {
      try {
        await openAppSettings();
      } catch (_) {}
    }
  }

  Future<void> _complete() async {
    await ref
        .read(userPreferencesProvider.notifier)
        .setHasCompletedOnboarding(true);
    if (mounted) {
      context.go(AppRoutes.home);
    }
  }

  Future<void> _pickLanguage(AppLocale activeLocale) async {
    final picked = await showLanguagePickerSheet(
      context,
      selectedLocale: activeLocale,
    );
    if (picked != null && mounted) {
      await ref.read(appLocaleProvider.notifier).setLocale(picked);
    }
  }

  ({String title, String body, String assetPath, IconData fallbackIcon})
  _slideContent(Translations strings, _OnboardingSlideKind kind) {
    return switch (kind) {
      _OnboardingSlideKind.language => (
        title: strings.onboarding.languageTitle,
        body: strings.onboarding.languageBody,
        assetPath: 'assets/images/onboarding/slide_0_language.png',
        fallbackIcon: Icons.translate_rounded,
      ),
      _OnboardingSlideKind.privateDesign => (
        title: strings.onboarding.privateTitle,
        body: strings.onboarding.privateBody,
        assetPath: 'assets/images/onboarding/slide_1_private.png',
        fallbackIcon: Icons.shield_outlined,
      ),
      _OnboardingSlideKind.picker => (
        title: strings.onboarding.pickerTitle,
        body: strings.onboarding.pickerBody,
        assetPath: 'assets/images/onboarding/slide_2_picker.png',
        fallbackIcon: Icons.touch_app_rounded,
      ),
      _OnboardingSlideKind.charts => (
        title: strings.onboarding.chartsTitle,
        body: strings.onboarding.chartsBody,
        assetPath: 'assets/images/onboarding/slide_3_charts.png',
        fallbackIcon: Icons.show_chart_rounded,
      ),
      _OnboardingSlideKind.alerts => (
        title: strings.onboarding.alertsTitle,
        body: strings.onboarding.alertsBody,
        assetPath: 'assets/images/onboarding/slide_4_alerts.png',
        fallbackIcon: Icons.notifications_active_outlined,
      ),
      _OnboardingSlideKind.openSource => (
        title: strings.onboarding.openSourceTitle,
        body: strings.onboarding.openSourceBody,
        assetPath: 'assets/images/onboarding/slide_5_opensource.png',
        fallbackIcon: Icons.favorite_outline_rounded,
      ),
      _OnboardingSlideKind.notifications => (
        title: strings.onboarding.notificationsTitle,
        body: strings.onboarding.notificationsBody,
        assetPath: 'assets/images/onboarding/slide_6_notifications.png',
        fallbackIcon: Icons.notifications_active_outlined,
      ),
      _OnboardingSlideKind.battery => (
        title: strings.onboarding.batteryTitle,
        body: strings.onboarding.batteryBody,
        assetPath: 'assets/images/onboarding/slide_7_battery.png',
        fallbackIcon: Icons.battery_saver_rounded,
      ),
    };
  }

  Widget? _buildSlideAction(
    BuildContext context,
    Translations strings,
    _OnboardingSlideKind kind,
    AppLocale activeLocale,
  ) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    switch (kind) {
      case _OnboardingSlideKind.language:
        final lang = SupportedLanguages.byLocale(activeLocale);
        final langLabel = lang.nativeName == lang.englishName
            ? lang.englishName
            : '${lang.englishName} (${lang.nativeName})';
        return FilledButton.tonalIcon(
          onPressed: () => _pickLanguage(activeLocale),
          icon: const Icon(Icons.translate_rounded),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(langLabel),
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
            ],
          ),
        );
      case _OnboardingSlideKind.notifications:
        if (_notificationGranted) {
          return _GrantedStatusChip(
            label: strings.onboarding.notificationsEnabled,
            backgroundColor: accent.softContainerFor(brightness),
            foregroundColor: accent.foregroundFor(brightness),
          );
        }
        return FilledButton.tonalIcon(
          onPressed: _requestNotification,
          icon: const Icon(Icons.notifications_active_outlined),
          label: Text(strings.onboarding.allowNotifications),
        );
      case _OnboardingSlideKind.battery:
        if (_batteryUnrestricted) {
          return _GrantedStatusChip(
            label: strings.onboarding.batteryUnrestricted,
            backgroundColor: accent.softContainerFor(brightness),
            foregroundColor: accent.foregroundFor(brightness),
          );
        }
        return FilledButton.tonalIcon(
          onPressed: _openBatterySettings,
          icon: const Icon(Icons.battery_saver_rounded),
          label: Text(strings.onboarding.openBatterySettings),
        );
      case _OnboardingSlideKind.privateDesign:
      case _OnboardingSlideKind.picker:
      case _OnboardingSlideKind.charts:
      case _OnboardingSlideKind.alerts:
      case _OnboardingSlideKind.openSource:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeLocale =
        ref.watch(appLocaleProvider).value ?? LocaleSettings.currentLocale;
    final strings = tr(context);
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;
    final isIOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final slides = <_OnboardingSlideKind>[
      _OnboardingSlideKind.language,
      _OnboardingSlideKind.privateDesign,
      _OnboardingSlideKind.picker,
      _OnboardingSlideKind.charts,
      _OnboardingSlideKind.alerts,
      _OnboardingSlideKind.openSource,
      _OnboardingSlideKind.notifications,
      if (!isIOS) _OnboardingSlideKind.battery,
    ];
    final currentIndex = _pageIndex.clamp(0, slides.length - 1);
    final isLastPage = currentIndex == slides.length - 1;

    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: _complete,
            child: Text(strings.onboarding.skip),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: slides.length,
                  onPageChanged: (index) => setState(() => _pageIndex = index),
                  itemBuilder: (context, index) {
                    final kind = slides[index];
                    final slide = _slideContent(strings, kind);
                    final actionWidget = _buildSlideAction(
                      context,
                      strings,
                      kind,
                      activeLocale,
                    );
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainer,
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(color: colorScheme.outline),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                slide.assetPath,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => Center(
                                  child: CircleAvatar(
                                    radius: 44,
                                    backgroundColor: accent.softContainerFor(
                                      brightness,
                                    ),
                                    child: Icon(
                                      slide.fallbackIcon,
                                      size: 44,
                                      color: accent.foregroundFor(brightness),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          slide.title,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          slide.body,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                          textAlign: TextAlign.center,
                        ),
                        if (actionWidget != null) ...[
                          const SizedBox(height: 16),
                          actionWidget,
                        ],
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < slides.length; i++)
                    AnimatedContainer(
                      duration: TrackUpMotion.fastDuration,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == currentIndex ? 26 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == currentIndex
                            ? accent.foregroundFor(brightness)
                            : colorScheme.outline,
                        borderRadius: BorderRadius.circular(
                          TrackUpMotion.pillRadius,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: isLastPage
                      ? _complete
                      : () => _pageController.nextPage(
                          duration: TrackUpMotion.standardDuration,
                          curve: Curves.easeOutCubic,
                        ),
                  child: Text(
                    isLastPage
                        ? strings.onboarding.getStarted
                        : strings.onboarding.next,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GrantedStatusChip extends StatelessWidget {
  const _GrantedStatusChip({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(TrackUpMotion.pillRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_rounded, size: 18, color: foregroundColor),
          const SizedBox(width: 8),
          Text(
            label,
            style: context.expressiveText.labelLarge.copyWith(
              color: foregroundColor,
            ),
          ),
        ],
      ),
    );
  }
}
