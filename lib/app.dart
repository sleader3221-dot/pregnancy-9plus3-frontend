import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/gen/app_localizations.dart';
import 'core/notifications/reminder_sync.dart';
import 'core/router/app_router.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';

class NinePlusThreeApp extends ConsumerStatefulWidget {
  const NinePlusThreeApp({super.key});

  @override
  ConsumerState<NinePlusThreeApp> createState() => _NinePlusThreeAppState();
}

class _NinePlusThreeAppState extends ConsumerState<NinePlusThreeApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    pendingNotificationRoute.addListener(_openPendingRoute);
    WidgetsBinding.instance.addPostFrameCallback((_) => _openPendingRoute());
  }

  /// Deep link from a tapped notification.
  void _openPendingRoute() {
    final route = pendingNotificationRoute.value;
    if (route == null || !mounted) return;
    pendingNotificationRoute.value = null;
    ref.read(appRouterProvider).go(route);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    pendingNotificationRoute.removeListener(_openPendingRoute);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(todayProvider.notifier).refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(languageProvider);
    // Keeps scheduled notifications in step with records and settings.
    ref.watch(reminderSyncProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      locale: Locale(language),
      routerConfig: ref.watch(appRouterProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
    );
  }
}
