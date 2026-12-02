import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/deck_art.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/warning_widgets.dart';
import '../../../domain/bp_thresholds.dart';
import '../../../domain/local_date.dart';
import '../data/health_repository.dart';
import 'wellness_controller.dart';

/// Log tab: "How are you today?" (mock-up slide 19). Records BP, weight,
/// symptoms, mood, sleep and water. BP prompts follow SPEC 7.5; the app never
/// comments on whether a value is normal (rule S1).
class WellnessLogScreen extends ConsumerWidget {
  const WellnessLogScreen({super.key});

  static const saveKey = Key('log-save');
  static const bpTileKey = Key('log-bp');
  static const weightTileKey = Key('log-weight');

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (ref.read(wellnessLogProvider).isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.logEmpty)));
      return;
    }
    final prompt = await ref.read(wellnessLogProvider.notifier).save();
    if (!context.mounted) return;
    switch (prompt) {
      case BpPrompt.warningSigns:
        openWarningSigns(context);
      case BpPrompt.contactClinicToday:
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            icon: const Icon(Icons.local_hospital_rounded),
            title: Text(l10n.bpContactClinicTitle),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  openWarningSigns(context);
                },
                child: Text(l10n.openWarningSigns),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.close),
              ),
            ],
          ),
        );
      case BpPrompt.none:
        messenger.showSnackBar(SnackBar(content: Text(l10n.logSaved)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final draft = ref.watch(wellnessLogProvider);
    final controller = ref.read(wellnessLogProvider.notifier);
    final symptoms = ref.watch(contentProvider).symptoms;

    return AppScaffold(
      title: l10n.logTitle,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.logTitle, style: theme.textTheme.headlineSmall),
          Text(
            l10n.logSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(color: semantic.muted),
          ),
        ],
      ),
      children: [
        _Section(
          title: l10n.bpAndWeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _MetricTile(
                        key: bpTileKey,
                        art: DeckArt.heart,
                        label: l10n.bpLabel,
                        value: draft.hasBp
                            ? l10n.bpValue(draft.systolic!, draft.diastolic!)
                            : null,
                        unit: l10n.bpUnit,
                        onTap: () => _editBp(context, ref),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _MetricTile(
                        key: weightTileKey,
                        art: DeckArt.growth,
                        label: l10n.weightLabel,
                        value: draft.weightKg == null
                            ? null
                            : l10n.weightKg(_kg(draft.weightKg!)),
                        onTap: () => _editWeight(context, ref),
                      ),
                    ),
                  ],
                ),
              ),
              const _LastReadings(),
            ],
          ),
        ),
        cardGap,
        _Section(
          title: l10n.anySymptoms,
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final s in symptoms.common)
                FilterChip(
                  label: Text(s.text),
                  selected: draft.symptoms.contains(s.code),
                  onSelected: (_) => controller.toggleSymptom(s.code),
                ),
              WarningSurface(
                child: ActionChip(
                  avatar: Icon(
                    Icons.emergency_rounded,
                    color: semantic.danger,
                    size: 18,
                  ),
                  label: Text(l10n.urgentSymptoms),
                  side: BorderSide(color: semantic.danger),
                  onPressed: () => openWarningSigns(context),
                ),
              ),
            ],
          ),
        ),
        cardGap,
        _Section(
          title: l10n.moodEnergy,
          child: _MoodPicker(
            selected: draft.mood,
            onSelected: controller.setMood,
          ),
        ),
        cardGap,
        _Section(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ValueRow(
                icon: Icons.bedtime_rounded,
                tile: semantic.lavender,
                label: l10n.sleepLabel,
                value: draft.sleepHours == null
                    ? l10n.tapToAdd
                    : l10n.sleepHours(draft.sleepHours!),
              ),
              Slider(
                value: (draft.sleepHours ?? 7).toDouble(),
                max: 12,
                divisions: 12,
                label: l10n.sleepHours(draft.sleepHours ?? 7),
                semanticFormatterCallback: (v) => l10n.sleepHours(v.round()),
                onChanged: (v) => controller.setSleep(v.round()),
              ),
              const SizedBox(height: AppSpacing.sm),
              _ValueRow(
                icon: Icons.water_drop_rounded,
                tile: semantic.sky,
                label: l10n.waterLabel,
                value: l10n.waterGlasses(draft.glasses),
              ),
              const SizedBox(height: AppSpacing.sm),
              _GlassCounter(
                count: draft.glasses,
                onStep: controller.stepGlasses,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        GradientPillButton(
          key: saveKey,
          label: l10n.saveLog,
          icon: Icons.favorite_rounded,
          onPressed: () => _save(context, ref),
        ),
      ],
    );
  }

  Future<void> _editBp(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final result = await showModalBottomSheet<(int, int)>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _NumberSheet(
        title: l10n.bpAndWeight,
        fields: [
          (const Key('bp-systolic'), l10n.systolicLabel, 50, 260),
          (const Key('bp-diastolic'), l10n.diastolicLabel, 30, 180),
        ],
        decimals: false,
      ),
    );
    if (result != null) {
      ref.read(wellnessLogProvider.notifier).setBp(result.$1, result.$2);
    }
  }

  Future<void> _editWeight(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final result = await showModalBottomSheet<(num, num)>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _NumberSheet(
        title: l10n.weightLabel,
        fields: [(const Key('weight-kg'), l10n.weightKgLabel, 25, 200)],
        decimals: true,
      ),
    );
    if (result != null) {
      ref.read(wellnessLogProvider.notifier).setWeight(result.$1.toDouble());
    }
  }
}

String _kg(num kg) => kg.toStringAsFixed(kg % 1 == 0 ? 0 : 1);

class _Section extends StatelessWidget {
  const _Section({this.title, required this.child});

  final String? title;
  final Widget child;

  @override
  Widget build(BuildContext context) => SoftCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) ...[
          Semantics(
            header: true,
            child: Text(title!, style: Theme.of(context).textTheme.titleMedium),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        child,
      ],
    ),
  );
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    super.key,
    required this.art,
    required this.label,
    required this.value,
    required this.onTap,
    this.unit,
  });

  final DeckArt art;
  final String label;
  final String? value;
  final String? unit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    return SoftCard(
      color: semantic.pink.background,
      elevated: false,
      radius: AppSpacing.tileRadius,
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      onTap: onTap,
      child: Row(
        children: [
          ArtIcon(art, size: 40),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: semantic.onStage,
                  ),
                ),
                Text(
                  value ?? l10n.tapToAdd,
                  style: value == null
                      ? theme.textTheme.labelSmall?.copyWith(
                          color: semantic.brandOnTint,
                        )
                      : theme.textTheme.titleMedium?.copyWith(
                          color: semantic.onStage,
                        ),
                ),
                if (value != null && unit != null)
                  Text(
                    unit!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: semantic.onStage,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LastReadings extends ConsumerWidget {
  const _LastReadings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final entries = ref.watch(latestMeasurementsProvider).value ?? const [];
    HealthEntry? first(HealthEntryType t) {
      for (final e in entries) {
        if (e.type == t) return e;
      }
      return null;
    }

    final bp = first(HealthEntryType.bp);
    final weight = first(HealthEntryType.weight);
    String date(HealthEntry e) =>
        formatDate(context, LocalDate.fromDateTime(e.recordedAt));
    final lines = [
      if (bp != null)
        '${l10n.bpLabel} ${l10n.lastReading(l10n.bpValue(bp.number('systolic')!.toInt(), bp.number('diastolic')!.toInt()), date(bp))}',
      if (weight != null)
        '${l10n.weightLabel} ${l10n.lastReading(l10n.weightKg(_kg(weight.number('kg')!)), date(weight))}',
    ];
    if (lines.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final line in lines)
            Text(
              line,
              style: theme.textTheme.labelSmall?.copyWith(
                color: semantic.muted,
              ),
            ),
        ],
      ),
    );
  }
}

class _MoodPicker extends StatelessWidget {
  const _MoodPicker({required this.selected, required this.onSelected});

  final Mood? selected;
  final ValueChanged<Mood> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final moods = [
      (
        Mood.happy,
        l10n.moodHappy,
        Icons.sentiment_very_satisfied_rounded,
        semantic.butter,
      ),
      (
        Mood.calm,
        l10n.moodCalm,
        Icons.sentiment_satisfied_rounded,
        semantic.mint,
      ),
      (
        Mood.tired,
        l10n.moodTired,
        Icons.sentiment_neutral_rounded,
        semantic.lavender,
      ),
      (
        Mood.sad,
        l10n.moodSad,
        Icons.sentiment_dissatisfied_rounded,
        semantic.peach,
      ),
    ];
    return Row(
      children: [
        for (final (mood, label, icon, tile) in moods)
          Expanded(
            child: Semantics(
              selected: mood == selected,
              button: true,
              label: label,
              excludeSemantics: true,
              child: InkWell(
                key: Key('mood-${mood.name}'),
                borderRadius: BorderRadius.circular(AppSpacing.tileRadius),
                onTap: () => onSelected(mood),
                child: AnimatedContainer(
                  duration: AppSpacing.motion,
                  margin: const EdgeInsetsDirectional.symmetric(horizontal: 2),
                  padding: const EdgeInsetsDirectional.symmetric(
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSpacing.tileRadius),
                    border: Border.all(
                      color: mood == selected
                          ? semantic.brand
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: tile.background,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 34, color: tile.accent),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: mood == selected
                              ? semantic.brandOnTint
                              : semantic.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ValueRow extends StatelessWidget {
  const _ValueRow({
    required this.icon,
    required this.tile,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final TileColors tile;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        IconBubble(icon: icon, tile: tile, size: 36),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(label, style: theme.textTheme.titleSmall)),
        Text(value, style: theme.textTheme.titleSmall),
      ],
    );
  }
}

class _GlassCounter extends StatelessWidget {
  const _GlassCounter({required this.count, required this.onStep});

  final int count;
  final ValueChanged<int> onStep;

  static const _shown = 8;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final semantic = SemanticColors.of(context);
    return Row(
      children: [
        IconButton.filledTonal(
          key: const Key('glass-minus'),
          tooltip: l10n.waterGlasses(count > 0 ? count - 1 : 0),
          onPressed: count == 0 ? null : () => onStep(-1),
          icon: const Icon(Icons.remove_rounded),
        ),
        Expanded(
          child: ExcludeSemantics(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 2,
              runSpacing: 2,
              children: [
                for (var i = 0; i < _shown; i++)
                  Icon(
                    Icons.local_drink_rounded,
                    size: 26,
                    color: i < count
                        ? semantic.sky.accent
                        : semantic.sky.background,
                  ),
              ],
            ),
          ),
        ),
        IconButton.filledTonal(
          key: const Key('glass-plus'),
          tooltip: l10n.waterGlasses(count + 1),
          onPressed: count >= 12 ? null : () => onStep(1),
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}

/// Bottom sheet with one or two whole-number (or one-decimal) fields.
class _NumberSheet extends StatefulWidget {
  const _NumberSheet({
    required this.title,
    required this.fields,
    required this.decimals,
  });

  final String title;
  final List<(Key, String, num, num)> fields;
  final bool decimals;

  @override
  State<_NumberSheet> createState() => _NumberSheetState();
}

class _NumberSheetState extends State<_NumberSheet> {
  final _form = GlobalKey<FormState>();
  late final _controllers = [
    for (final _ in widget.fields) TextEditingController(),
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final values = [for (final c in _controllers) num.parse(c.text)];
    final result = widget.decimals
        ? (values.first, values.length > 1 ? values[1] : 0)
        : (values.first.toInt(), values.length > 1 ? values[1].toInt() : 0);
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpacing.xl,
        0,
        AppSpacing.xl,
        MediaQuery.viewInsetsOf(context).bottom + AppSpacing.xl,
      ),
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            for (final (i, (key, label, min, max))
                in widget.fields.indexed) ...[
              TextFormField(
                key: key,
                controller: _controllers[i],
                autofocus: i == 0,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: widget.decimals,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(widget.decimals ? r'[0-9.]' : r'[0-9]'),
                  ),
                ],
                decoration: InputDecoration(labelText: label),
                validator: (v) {
                  final n = num.tryParse(v ?? '');
                  return n == null || n < min || n > max
                      ? l10n.invalidNumber
                      : null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            FilledButton(
              key: const Key('number-save'),
              onPressed: _submit,
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
