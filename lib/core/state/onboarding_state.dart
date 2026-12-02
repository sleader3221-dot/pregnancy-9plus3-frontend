import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_state.dart';

/// Whether the user has finished onboarding (drives the router redirect).
class OnboardedNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(onboardingCompleteProvider);

  void set(bool value) => state = value;
}

final onboardedProvider = NotifierProvider<OnboardedNotifier, bool>(
  OnboardedNotifier.new,
);
