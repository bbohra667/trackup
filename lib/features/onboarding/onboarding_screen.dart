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

enum _OnboardingPermissionKind { none, notifications, battery }

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.title,
    required this.body,
    required this.assetPath,
    required this.fallbackIcon,
    this.permissionKind = _OnboardingPermissionKind.none,
  });

  final String title;
  final String body;
  final String assetPath;
  final IconData fallbackIcon;
  final _OnboardingPermissionKind permissionKind;
}

const List<_OnboardingSlide> _baseSlides = [
  _OnboardingSlide(
    title: 'Private by Design',
    body: 'All price extraction, anomaly detection, and price history stay strictly on your device — no accounts or external servers.',
    assetPath: 'assets/images/onboarding/slide_1_private.png',
    fallbackIcon: Icons.shield_outlined,
  ),
  _OnboardingSlide(
    title: 'Tap Any Price on Any Store',
    body: 'Browse directly inside TrackUp, dismiss cookie popups automatically, and tap the price tag to capture its resilient selector.',
    assetPath: 'assets/images/onboarding/slide_2_picker.png',
    fallbackIcon: Icons.touch_app_rounded,
  ),
  _OnboardingSlide(
    title: 'Smart Charts & Quarantine Protection',
    body: 'Explore 365-day price trends and target thresholds while suspicious drops are verified automatically before alerting you.',
    assetPath: 'assets/images/onboarding/slide_3_charts.png',
    fallbackIcon: Icons.show_chart_rounded,
  ),
  _OnboardingSlide(
    title: 'Instant Alerts with Quiet Hours',
    body: 'Get notified when prices drop, hit your target, or restock — with configurable quiet hours and visual PNG deal card sharing.',
    assetPath: 'assets/images/onboarding/slide_4_alerts.png',
    fallbackIcon: Icons.notifications_active_outlined,
  ),
  _OnboardingSlide(
    title: '100% Open Source & Unlimited',
    body: 'No subscriptions, no paywalls, no ads, and no item limits. Every feature in TrackUp is completely free for everyone.',
    assetPath: 'assets/images/onboarding/slide_5_opensource.png',
    fallbackIcon: Icons.favorite_outline_rounded,
  ),
  _OnboardingSlide(
    title: 'Allow Price Drop Alerts',
    body: 'Enable notifications so TrackUp can alert you the moment a tracked price drops, hits your target, or comes back in stock.',
    assetPath: 'assets/images/onboarding/slide_6_notifications.png',
    fallbackIcon: Icons.notifications_active_outlined,
    permissionKind: _OnboardingPermissionKind.notifications,
  ),
];

const _OnboardingSlide _batterySlide = _OnboardingSlide(
  title: 'Unrestricted Background Checks',
  body: 'Set TrackUp to Unrestricted in Android Battery Optimization so scheduled price checks keep running reliably in the background.',
  assetPath: 'assets/images/onboarding/slide_7_battery.png',
  fallbackIcon: Icons.battery_saver_rounded,
  permissionKind: _OnboardingPermissionKind.battery,
);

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

  Widget? _buildPermissionAction(BuildContext context, _OnboardingSlide slide) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    switch (slide.permissionKind) {
      case _OnboardingPermissionKind.none:
        return null;
      case _OnboardingPermissionKind.notifications:
        if (_notificationGranted) {
          return _GrantedStatusChip(
            label: 'Notifications Enabled',
            backgroundColor: accent.softContainerFor(brightness),
            foregroundColor: accent.foregroundFor(brightness),
          );
        }
        return FilledButton.tonalIcon(
          onPressed: _requestNotification,
          icon: const Icon(Icons.notifications_active_outlined),
          label: const Text('Allow Notifications'),
        );
      case _OnboardingPermissionKind.battery:
        if (_batteryUnrestricted) {
          return _GrantedStatusChip(
            label: 'Battery Unrestricted',
            backgroundColor: accent.softContainerFor(brightness),
            foregroundColor: accent.foregroundFor(brightness),
          );
        }
        return FilledButton.tonalIcon(
          onPressed: _openBatterySettings,
          icon: const Icon(Icons.battery_saver_rounded),
          label: const Text('Open Battery Settings'),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;
    final isIOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final slides = isIOS
        ? _baseSlides
        : <_OnboardingSlide>[..._baseSlides, _batterySlide];
    final currentIndex = _pageIndex.clamp(0, slides.length - 1);
    final isLastPage = currentIndex == slides.length - 1;

    return Scaffold(
      appBar: AppBar(
        actions: [TextButton(onPressed: _complete, child: const Text('Skip'))],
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
                    final slide = slides[index];
                    final permissionAction = _buildPermissionAction(
                      context,
                      slide,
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
                        if (permissionAction != null) ...[
                          const SizedBox(height: 16),
                          permissionAction,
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
                  child: Text(isLastPage ? 'Get Started' : 'Next'),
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
