import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'data/preferences/background_status_store.dart';
import 'i18n/strings.g.dart';
import 'i18n/supported_languages.dart';
import 'services/background/background_dispatcher.dart';
import 'services/background/background_scheduler.dart';
import 'services/notifications/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final languageCode = await BackgroundStatusStore().getAppLanguage();
  LocaleSettings.setLocaleSync(SupportedLanguages.byCode(languageCode).locale);

  final notifications = NotificationService();
  await notifications.initialize();

  final scheduler = BackgroundScheduler();
  await scheduler.initialize(trackUpCallbackDispatcher);

  runApp(const ProviderScope(child: TrackUpApp()));
}
