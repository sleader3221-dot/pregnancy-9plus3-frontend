import 'package:go_router/go_router.dart';

import '../../features/anc/presentation/anc_screen.dart';
import '../../features/reminders/presentation/reminders_screen.dart';
import 'app_router.dart';
import 'routes.dart';

/// Routes for the care modules (ANC, wellness, child, reminders, privacy).
final List<RouteBase> featureRoutes = [
  GoRoute(
    path: Routes.anc,
    pageBuilder: (context, state) => page(state, const AncScreen()),
  ),
  GoRoute(
    path: Routes.reminders,
    pageBuilder: (context, state) => page(state, const RemindersScreen()),
  ),
];
