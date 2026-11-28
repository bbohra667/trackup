import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.title,
    required this.body,
    required this.assetPath,
    required this.fallbackIcon,
  });

  final String title;
  final String body;
  final String assetPath;
  final IconData fallbackIcon;
}

const List<_OnboardingSlide> _slides = [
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
];

/// Full 5-page Material 3 Expressive onboarding walkthrough showcasing custom
/// illustrations, spring dot indicators, Skip, and Get Started actions.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _pageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    await ref
        .read(userPreferencesProvider.notifier)
        .setHasCompletedOnboarding(true);
    if (mounted) {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;
    final isLastPage = _pageIndex == _slides.length - 1;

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
                  itemCount: _slides.length,
                  onPageChanged: (index) => setState(() => _pageIndex = index),
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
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
                        const SizedBox(height: 28),
                        Text(
                          slide.title,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          slide.body,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < _slides.length; i++)
                    AnimatedContainer(
                      duration: TrackUpMotion.fastDuration,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == _pageIndex ? 26 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _pageIndex
                            ? accent.foregroundFor(brightness)
                            : colorScheme.outline,
                        borderRadius: BorderRadius.circular(
                          TrackUpMotion.pillRadius,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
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
