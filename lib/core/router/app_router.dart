import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/gallery/gallery_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/warning_signs/presentation/warning_signs_screen.dart';
import 'routes.dart';

/// Material page with the default platform transition.
Page<void> _page(GoRouterState state, Widget child) =>
    MaterialPage<void>(key: state.pageKey, child: child);

/// The warning-signs route has no transition animation (rule S2).
Page<void> _instantPage(GoRouterState state, Widget child) =>
    NoTransitionPage<void>(key: state.pageKey, child: child);

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        pageBuilder: (context, state) => _page(state, const HomeScreen()),
      ),
      GoRoute(
        path: Routes.warningSigns,
        pageBuilder: (context, state) =>
            _instantPage(state, const WarningSignsScreen()),
      ),
      GoRoute(
        path: Routes.gallery,
        pageBuilder: (context, state) => _page(state, const GalleryScreen()),
      ),
    ],
  );
});
