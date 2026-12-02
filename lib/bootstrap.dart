import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/misc.dart';

import 'core/clock/clock.dart';
import 'core/config/build_config.dart';
import 'core/content/content_repository.dart';
import 'core/db/app_database.dart';
import 'core/db/providers.dart';
import 'core/l10n/gen/app_localizations.dart';
import 'core/notifications/notification_service.dart';
import 'core/notifications/reminder_sync.dart';
import 'core/security/key_store.dart';
import 'core/security/security_providers.dart';
import 'core/state/app_state.dart';
import 'features/child_immunisation/data/child_repository.dart';
import 'features/onboarding/data/profile_repository.dart';
import 'features/pregnancy/data/pregnancy_repository.dart';
import 'features/settings/data/demo_seeder.dart';
import 'features/settings/data/settings_repository.dart';

/// Onboarding is complete when there is a profile, active consent and a
/// pregnancy or child record.
Future<bool> isOnboardingComplete(AppDatabase db, Clock clock) async {
  final profiles = ProfileRepository(db, clock);
  if (await profiles.profile() == null) return false;
  if (await profiles.activeConsent() == null) return false;
  if (await PregnancyRepository(db, clock).latest() != null) return true;
  return (await ChildRepository(db, clock).children()).isNotEmpty;
}

/// Provider overrides for an opened database and loaded content.
Future<List<Override>> appOverrides({
  required AppDatabase db,
  required ContentCatalog catalog,
  required SecretStore secrets,
  NotificationService? notifications,
  Clock clock = const SystemClock(),
}) async {
  return [
    notificationServiceProvider.overrideWithValue(
      notifications ?? FakeNotificationService(),
    ),
    clockProvider.overrideWithValue(clock),
    databaseProvider.overrideWithValue(db),
    contentCatalogProvider.overrideWithValue(catalog),
    secretStoreProvider.overrideWithValue(secrets),
    initialSettingsProvider.overrideWithValue(
      await SettingsRepository(db).all(),
    ),
    onboardingCompleteProvider.overrideWithValue(
      await isOnboardingComplete(db, clock),
    ),
  ];
}

/// Start-up: secure storage → database key → encrypted DB → content.
Future<List<Override>> bootstrap() async {
  const clock = SystemClock();
  final secrets = SecureStorageSecretStore();
  final key = await DatabaseKeyManager(secrets).obtainKey();
  final db = openEncryptedDatabase(await databaseFile(), key);
  final catalog = await ContentCatalog.load(rootBundle);
  if (BuildConfig.demoBuild) await DemoSeeder(db, clock).seedIfEmpty();
  final language = await SettingsRepository(db).get('language') ?? 'en';
  final l10n = lookupAppLocalizations(Locale(language));
  final notifications = LocalNotificationService();
  await notifications.init(
    channels: ChannelNames(
      critical: l10n.channelCritical,
      care: l10n.channelCare,
      wellness: l10n.channelWellness,
    ),
    onTap: (route) => pendingNotificationRoute.value = route,
  );
  pendingNotificationRoute.value = await notifications.launchRoute();
  return appOverrides(
    db: db,
    catalog: catalog,
    secrets: secrets,
    notifications: notifications,
  );
}
