import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';

/// Clean Material 3 Expressive placeholder shell for routes implemented in
/// subsequent phases.
class RoutePlaceholderScreen extends StatelessWidget {
  const RoutePlaceholderScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.phaseLabel,
    this.secondaryActionLabel,
    this.onSecondaryAction,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String phaseLabel;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: accent.softContainerFor(brightness),
                        borderRadius: BorderRadius.circular(
                          TrackUpMotion.pillRadius,
                        ),
                      ),
                      child: Text(
                        phaseLabel,
                        style: context.expressiveText.labelMedium.copyWith(
                          color: accent.foregroundFor(brightness),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Icon(icon, size: 48, color: colorScheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    if (secondaryActionLabel != null &&
                        onSecondaryAction != null) ...[
                      OutlinedButton(
                        onPressed: onSecondaryAction,
                        child: Text(secondaryActionLabel!),
                      ),
                      const SizedBox(height: 10),
                    ],
                    FilledButton.tonal(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(AppRoutes.home);
                        }
                      },
                      child: const Text('Back to Watchlist'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Interactive Phase 1 onboarding welcome screen allowing the user to mark
/// onboarding complete and proceed into the main Watchlist Home.
class OnboardingShellScreen extends ConsumerWidget {
  const OnboardingShellScreen({super.key});

  Future<void> _complete(BuildContext context, WidgetRef ref) async {
    await ref
        .read(userPreferencesProvider.notifier)
        .setHasCompletedOnboarding(true);
    if (context.mounted) {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () => _complete(context, ref),
            child: const Text('Skip'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: accent.softContainerFor(brightness),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  Icons.trending_down_rounded,
                  size: 38,
                  color: accent.foregroundFor(brightness),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Track prices privately on your device.',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 12),
              Text(
                'Monitor any storefront directly from your phone without accounts or external tracking servers.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => _complete(context, ref),
                child: const Text('Get Started'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
