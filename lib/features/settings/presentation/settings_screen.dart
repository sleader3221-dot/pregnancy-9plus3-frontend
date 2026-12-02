import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/build_config.dart';
import '../../../core/db/providers.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import 'emergency_contact_dialog.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = ref.watch(languageProvider);
    final contacts = ref.watch(emergencyContactsProvider).value ?? const [];
    final names = {
      'en': l10n.languageNameEn,
      'kn': l10n.languageNameKn,
      'hi': l10n.languageNameHi,
      'ur': l10n.languageNameUr,
    };

    return AppScaffold(
      title: l10n.settingsTitle,
      showFooter: false,
      children: [
        Text(l10n.languageSetting, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        DropdownMenu<String>(
          key: const Key('language-menu'),
          initialSelection: language,
          expandedInsets: EdgeInsetsDirectional.zero,
          dropdownMenuEntries: [
            for (final e in names.entries)
              DropdownMenuEntry(value: e.key, label: e.value),
          ],
          onSelected: (v) {
            if (v != null) {
              ref.read(settingsRepositoryProvider).set(SettingKeys.language, v);
              ref.read(profileRepositoryProvider).profile().then((p) {
                if (p != null) {
                  ref
                      .read(profileRepositoryProvider)
                      .saveProfile(
                        displayName: p.displayName,
                        language: v,
                        ageYears: p.ageYears,
                        district: p.district,
                        state: p.state,
                        phone: p.phone,
                      );
                }
              });
            }
          },
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.yourContacts, style: theme.textTheme.titleMedium),
        for (final c in contacts)
          ListTile(
            contentPadding: EdgeInsetsDirectional.zero,
            leading: Icon(
              c.isPrimary ? Icons.star : Icons.person_outline,
              color: theme.colorScheme.primary,
            ),
            title: Text(c.label),
            subtitle: Text(c.phone),
            trailing: IconButton(
              tooltip: l10n.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () =>
                  ref.read(profileRepositoryProvider).deleteContact(c.id),
            ),
          ),
        TextButton.icon(
          icon: const Icon(Icons.person_add_alt),
          label: Text(l10n.addEmergencyContact),
          onPressed: () => showEmergencyContactDialog(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (BuildConfig.showReviewBadges)
          ListTile(
            contentPadding: EdgeInsetsDirectional.zero,
            leading: const Icon(Icons.palette_outlined),
            title: Text(l10n.galleryTitle),
            onTap: () => context.push(Routes.gallery),
          ),
      ],
    );
  }
}
