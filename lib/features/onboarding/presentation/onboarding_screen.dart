import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/providers.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/router/routes.dart';
import '../../../core/state/app_state.dart';
import '../../../core/state/onboarding_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/deck_art.dart';
import '../../../core/widgets/decor.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../../domain/local_date.dart';
import '../../../domain/pregnancy_dates.dart';
import '../data/profile_repository.dart';

/// Deck slide 7 / SPEC: language → privacy notice → consent → LMP/EDD →
/// profile → optional history. Only essential data; each field says why.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  static const nextKey = Key('onboarding-next');
  static const startKey = Key('onboarding-start');
  static const getStartedKey = Key('onboarding-get-started');

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _steps = 6;
  var _welcome = true;
  var _step = 0;
  var _consentCore = false;
  var _consentReminders = true;
  LocalDate? _lmp;
  LocalDate? _edd;
  String? _dateError;
  var _saving = false;
  final _profileForm = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _district = TextEditingController();
  final _state = TextEditingController();
  final _phone = TextEditingController();
  final _conditions = TextEditingController();
  final _allergies = TextEditingController();
  final _medicines = TextEditingController();
  final _complications = TextEditingController();
  final _gravida = TextEditingController();

  @override
  void dispose() {
    for (final c in [
      _name,
      _age,
      _district,
      _state,
      _phone,
      _conditions,
      _allergies,
      _medicines,
      _complications,
      _gravida,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _validateDates(AppLocalizations l10n) {
    final today = ref.read(todayProvider);
    if (_lmp == null && _edd == null) return l10n.datesRequired;
    String? message(DateRejection? r) => switch (r) {
      DateRejection.inFuture => l10n.dateErrorFuture,
      DateRejection.tooLongAgo => l10n.dateErrorTooOld,
      DateRejection.tooFarAhead => l10n.dateErrorTooFar,
      null => null,
    };
    return message(_lmp == null ? null : validateLmp(_lmp!, today)) ??
        message(_edd == null ? null : validateEdd(_edd!, today));
  }

  bool get _canContinue => switch (_step) {
    2 => _consentCore,
    _ => !_saving,
  };

  Future<void> _next() async {
    final l10n = AppLocalizations.of(context);
    if (_step == 3) {
      final error = _validateDates(l10n);
      setState(() => _dateError = error);
      if (error != null) return;
    }
    if (_step == 4 && !_profileForm.currentState!.validate()) return;
    if (_step < _steps - 1) {
      setState(() => _step++);
      return;
    }
    await _finish();
  }

  Future<void> _finish() async {
    setState(() => _saving = true);
    final profiles = ref.read(profileRepositoryProvider);
    String? text(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    await profiles.grantConsent({
      ConsentPurpose.core,
      if (_consentReminders) ConsentPurpose.reminders,
    });
    await profiles.saveProfile(
      displayName: _name.text.trim(),
      language: ref.read(languageProvider),
      ageYears: int.tryParse(_age.text),
      district: text(_district),
      state: text(_state),
      phone: text(_phone),
    );
    final history = [_conditions, _allergies, _medicines, _complications];
    if (history.any((c) => c.text.trim().isNotEmpty)) {
      await profiles.saveMedicalHistory(
        conditions: text(_conditions),
        allergies: text(_allergies),
        reportedMedicines: text(_medicines),
        previousComplications: text(_complications),
      );
    }
    await ref
        .read(pregnancyRepositoryProvider)
        .register(
          lmp: _lmp,
          eddClinician: _edd,
          gravida: int.tryParse(_gravida.text),
        );
    ref.read(onboardedProvider.notifier).set(true);
    if (mounted) context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final last = _step == _steps - 1;
    if (_welcome) {
      return _WelcomePage(onStart: () => setState(() => _welcome = false));
    }
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          icon: const BackButtonIcon(),
          onPressed: () => setState(() {
            if (_step == 0) {
              _welcome = true;
            } else {
              _step--;
            }
          }),
        ),
        title: Text(l10n.careProfileTitle),
        actions: const [WarningSignsAction()],
      ),
      body: DecorBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.xl,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (_step + 1) / _steps,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text(
                      l10n.stepOf(_step + 1, _steps),
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
                  children: switch (_step) {
                    0 => _languageStep(l10n, theme),
                    1 => _privacyStep(l10n, theme),
                    2 => _consentStep(l10n, theme),
                    3 => _datesStep(l10n, theme),
                    4 => _profileStep(l10n, theme),
                    _ => _historyStep(l10n, theme),
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.xl,
                  AppSpacing.sm,
                  AppSpacing.xl,
                  AppSpacing.lg,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    key: last
                        ? OnboardingScreen.startKey
                        : OnboardingScreen.nextKey,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                    onPressed: _canContinue ? _next : null,
                    child: Text(
                      last ? l10n.startJourney.toUpperCase() : l10n.next,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _header(ThemeData theme, String title, String body) => [
    Text(title, style: theme.textTheme.headlineSmall),
    const SizedBox(height: AppSpacing.sm),
    Text(body, style: theme.textTheme.bodyLarge),
    const SizedBox(height: AppSpacing.lg),
  ];

  List<Widget> _languageStep(AppLocalizations l10n, ThemeData theme) {
    final current = ref.watch(languageProvider);
    final names = {
      'en': l10n.languageNameEn,
      'kn': l10n.languageNameKn,
      'hi': l10n.languageNameHi,
      'ur': l10n.languageNameUr,
    };
    return [
      ..._header(theme, l10n.onbLanguageTitle, l10n.onbLanguageBody),
      RadioGroup<String>(
        groupValue: current,
        onChanged: (v) {
          if (v != null) {
            ref.read(settingsRepositoryProvider).set(SettingKeys.language, v);
          }
        },
        child: SoftCard(
          padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
          child: Column(
            children: [
              for (final e in names.entries)
                RadioListTile<String>(value: e.key, title: Text(e.value)),
            ],
          ),
        ),
      ),
    ];
  }

  List<Widget> _privacyStep(AppLocalizations l10n, ThemeData theme) => [
    ..._header(theme, l10n.onbPrivacyTitle, l10n.onbPrivacyBody),
    for (final (icon, text) in [
      (Icons.checklist, l10n.onbPrivacyPoint1),
      (Icons.medical_information_outlined, l10n.onbPrivacyPoint2),
      (Icons.local_hospital_outlined, l10n.onbPrivacyPoint3),
    ])
      Padding(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
        child: SoftCard(
          padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
          child: ListTile(
            leading: IconBubble(
              icon: icon,
              tile: SemanticColors.of(context).pink,
              size: 44,
            ),
            title: Text(text, style: theme.textTheme.bodyLarge),
          ),
        ),
      ),
  ];

  List<Widget> _consentStep(AppLocalizations l10n, ThemeData theme) => [
    ..._header(theme, l10n.onbConsentTitle, l10n.onbConsentBody),
    SoftCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
      child: SwitchListTile(
        value: _consentCore,
        onChanged: (v) => setState(() => _consentCore = v),
        title: Text(l10n.consentCoreTitle),
        subtitle: Text(
          _consentCore
              ? l10n.consentCoreBody
              : '${l10n.consentCoreBody} ${l10n.consentRequired}',
        ),
      ),
    ),
    const SizedBox(height: AppSpacing.md),
    SoftCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
      child: SwitchListTile(
        value: _consentReminders,
        onChanged: (v) => setState(() => _consentReminders = v),
        title: Text(l10n.consentRemindersTitle),
        subtitle: Text(l10n.consentRemindersBody),
      ),
    ),
  ];

  Future<LocalDate?> _pick(LocalDate first, LocalDate last, LocalDate? now) =>
      showDatePicker(
        context: context,
        firstDate: first.toDateTime(),
        lastDate: last.toDateTime(),
        initialDate: (now ?? last).toDateTime(),
      ).then((d) => d == null ? null : LocalDate.fromDateTime(d));

  List<Widget> _datesStep(AppLocalizations l10n, ThemeData theme) {
    final today = ref.watch(todayProvider);
    Widget picker({
      required Key key,
      required String label,
      required LocalDate? value,
      required LocalDate first,
      required LocalDate last,
      required ValueChanged<LocalDate?> onChanged,
    }) => SoftCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.xs),
      child: ListTile(
        key: key,
        leading: const ArtIcon(DeckArt.calendar, size: 44),
        title: Text(label),
        subtitle: Text(
          value == null ? l10n.selectDate : formatDate(context, value),
        ),
        trailing: value == null
            ? null
            : IconButton(
                tooltip: l10n.clearDate,
                icon: const Icon(Icons.clear),
                onPressed: () => onChanged(null),
              ),
        onTap: () async {
          final picked = await _pick(first, last, value);
          if (picked != null) onChanged(picked);
        },
      ),
    );
    return [
      ..._header(theme, l10n.onbDatesTitle, l10n.onbDatesBody),
      picker(
        key: const Key('pick-lmp'),
        label: l10n.lmpLabel,
        value: _lmp,
        first: today.addDays(-maxGestationDays),
        last: today,
        onChanged: (d) => setState(() {
          _lmp = d;
          _dateError = null;
        }),
      ),
      const SizedBox(height: AppSpacing.sm),
      picker(
        key: const Key('pick-edd'),
        label: l10n.eddClinicianLabel,
        value: _edd,
        first: today.addDays(pregnancyLengthDays - maxGestationDays),
        last: today.addDays(pregnancyLengthDays),
        onChanged: (d) => setState(() {
          _edd = d;
          _dateError = null;
        }),
      ),
      const SizedBox(height: AppSpacing.md),
      if (_dateError != null)
        Text(
          _dateError!,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
      Text(
        l10n.datesWhy,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    ];
  }

  Widget _field(
    TextEditingController c,
    String label,
    String? why, {
    TextInputType? keyboard,
    String? Function(String?)? validator,
    List<TextInputFormatter>? formatters,
    Key? key,
  }) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
    child: TextFormField(
      key: key,
      controller: c,
      keyboardType: keyboard,
      inputFormatters: formatters,
      validator: validator,
      decoration: InputDecoration(labelText: label, helperText: why),
    ),
  );

  List<Widget> _profileStep(AppLocalizations l10n, ThemeData theme) => [
    ..._header(theme, l10n.onbProfileTitle, l10n.onbPrivacyPoint1),
    Form(
      key: _profileForm,
      child: Column(
        children: [
          _field(
            _name,
            l10n.nameLabel,
            l10n.nameWhy,
            key: const Key('field-name'),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l10n.nameRequired : null,
          ),
          _field(
            _age,
            l10n.ageLabel,
            l10n.ageWhy,
            keyboard: TextInputType.number,
            formatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (v) {
              if (v == null || v.isEmpty) return null;
              final n = int.tryParse(v);
              return (n == null || n < 10 || n > 60) ? l10n.ageInvalid : null;
            },
          ),
          _field(_district, l10n.districtLabel, l10n.districtWhy),
          _field(_state, l10n.stateLabel, null),
          _field(
            _phone,
            l10n.phoneLabel,
            l10n.phoneWhy,
            keyboard: TextInputType.phone,
            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))],
          ),
        ],
      ),
    ),
  ];

  List<Widget> _historyStep(AppLocalizations l10n, ThemeData theme) => [
    ..._header(theme, l10n.onbHistoryTitle, l10n.onbHistoryBody),
    _field(
      _gravida,
      l10n.gravidaLabel,
      null,
      keyboard: TextInputType.number,
      formatters: [FilteringTextInputFormatter.digitsOnly],
    ),
    _field(_conditions, l10n.historyConditions, null),
    _field(_allergies, l10n.historyAllergies, null),
    _field(_medicines, l10n.historyMedicines, null),
    _field(_complications, l10n.historyComplications, null),
  ];
}

/// Welcome page (mock-up slide 2): emblem, word-mark, tagline, the deck's
/// mother-and-child art and "Get started". Warning signs stay one tap away.
class _WelcomePage extends StatelessWidget {
  const _WelcomePage({required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return Scaffold(
      body: DecorBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Padding(
                  padding: EdgeInsetsDirectional.all(AppSpacing.sm),
                  child: WarningSignsAction(),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  children: [
                    const DeckIllustration(
                      DeckImages.logo,
                      height: 112,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wordmark(
                      first: l10n.wordmarkPregnancy,
                      second: l10n.appTitle,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.welcomeTagline,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: semantic.ink,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.heroRadius,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: semantic.shadow,
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const AspectRatio(
                        aspectRatio: 1240 / 753,
                        child: DeckIllustration(
                          DeckImages.heroFamily,
                          radius: AppSpacing.heroRadius,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      l10n.welcomeJourney,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.onbPrivacyPoint2,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: semantic.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
                child: GradientPillButton(
                  key: OnboardingScreen.getStartedKey,
                  label: l10n.getStarted,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: onStart,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
