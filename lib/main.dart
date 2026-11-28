import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'services/background/background_dispatcher.dart';
import 'services/background/background_scheduler.dart';
import 'services/notifications/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final notifications = NotificationService();
  await notifications.initialize();

  final scheduler = BackgroundScheduler();
  await scheduler.initialize(trackUpCallbackDispatcher);
  await scheduler.scheduleAutoPauseCheck();

  runApp(const ProviderScope(child: TrackUpApp()));
}
