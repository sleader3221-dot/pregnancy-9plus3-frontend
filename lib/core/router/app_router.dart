import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/gallery/gallery_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/pregnancy/presentation/tips_screen.dart';
import '../../features/pregnancy/presentation/week_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/warning_signs/presentation/warning_signs_screen.dart';
import '../config/build_config.dart';
import '../content/content_models.dart';
import '../state/onboarding_state.dart';
import 'feature_routes.dart';
import 'routes.dart';

/// Material page with the default platform transition.
Page<void> page(GoRouterState state, Widget child) =>
    MaterialPage<void>(key: state.pageKey, child: child);

/// The warning-signs route has no transition animation (rule S2).
Page<void> _instantPage(GoRouterState state, Widget child) =>
    NoTransitionPage<void>(key: state.pageKey, child: child);

/// Routes reachable before onboarding.
const _publicRoutes = {Routes.onboarding, Routes.warningSigns};

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboarded = ValueNotifier<bool>(ref.read(onboardedProvider));
  ref
    ..listen(onboardedProvider, (_, next) => onboarded.value = next)
    ..onDispose(onboarded.dispose);
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: onboarded.value ? Routes.home : Routes.onboarding,
    refreshListenable: onboarded,
    redirect: (context, state) {
      final path = state.uri.path;
      if (!onboarded.value && !_publicRoutes.contains(path)) {
        return Routes.onboarding;
      }
      if (onboarded.value && path == Routes.onboarding) return Routes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.onboarding,
        pageBuilder: (context, state) => page(state, const OnboardingScreen()),
      ),
      GoRoute(
        path: Routes.home,
        pageBuilder: (context, state) => page(state, const HomeScreen()),
      ),
      GoRoute(
        path: Routes.warningSigns,
        pageBuilder: (context, state) => _instantPage(
          state,
          WarningSignsScreen(
            initialList: state.uri.queryParameters['list'] == null
                ? null
                : WarningListKind.fromKey(state.uri.queryParameters['list']),
          ),
        ),
      ),
      GoRoute(
        path: '${Routes.week}/:week',
        pageBuilder: (context, state) => page(
          state,
          WeekScreen(week: int.tryParse(state.pathParameters['week']!) ?? 1),
        ),
      ),
      GoRoute(
        path: Routes.tips,
        pageBuilder: (context, state) => page(state, const TipsScreen()),
      ),
      GoRoute(
        path: Routes.settings,
        pageBuilder: (context, state) => page(state, const SettingsScreen()),
      ),
      if (BuildConfig.showReviewBadges)
        GoRoute(
          path: Routes.gallery,
          pageBuilder: (context, state) => page(state, const GalleryScreen()),
        ),
      ...featureRoutes,
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
