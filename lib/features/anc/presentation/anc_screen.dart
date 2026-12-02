import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/content/content_repository.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/providers.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/semantic_colors.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/format.dart';
import '../../../core/widgets/review_badge.dart';
import '../../../core/widgets/status_pill.dart';
import '../../../domain/local_date.dart';
import 'visit_labels.dart';

/// ANC calendar: common check windows from the due date, plus the visits
/// the family records (rule: the user can always edit clinic dates).
class AncScreen extends ConsumerWidget {
  const AncScreen({super.key});

  static const addVisitKey = Key('anc-add-visit');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final semantic = SemanticColors.of(context);
    final today = ref.watch(todayProvider);
    final stage = ref.watch(pregnancyStageProvider);
    final schedule = ref.watch(contentCatalogProvider).config.anc;
    final content = ref.watch(contentProvider);
    final visits = ref.watch(ancVisitsProvider).value ?? const [];
    final upcoming = visits.where(
      (v) => v.completedDate == null && !v.scheduledDate.isBefore(today),
    );
    final past = visits.where(
      (v) => v.completedDate != null || v.scheduledDate.isBefore(today),
    );

    return AppScaffold(
      title: l10n.ancTitle,
      floatingActionButton: FloatingActionButton.extended(
        key: addVisitKey,
        icon: const Icon(Icons.add),
        label: Text(l10n.ancAddVisit),
        onPressed: () => showVisitDialog(context, ref),
      ),
      children: [
        if (stage != null) ...[
          Text(l10n.ancSuggested, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          ReviewBadge(pending: schedule.requiresReview),
          Text(l10n.ancSuggestedBody, style: theme.textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.sm),
          for (final item in schedule.items)
            () {
              final base = stage.activeEdd.addDays(-280);
              final start = base.addDays(item.startGestationDays);
              final end = base.addDays(item.endGestationDays);
              final (label, icon, bg) = today.isAfter(end)
                  ? (
                      l10n.ancWindowPassed,
                      Icons.history,
                      theme.colorScheme.surfaceContainerHighest,
                    )
                  : today.isBefore(start)
                  ? (
                      l10n.ancWindowLater,
                      Icons.schedule,
                      theme.colorScheme.tertiaryContainer,
                    )
                  : (
                      l10n.ancWindowNow,
                      Icons.event_available,
                      semantic.stagePregnancy,
                    );
              return Card(
                margin: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        content.vaccines.label(item.labelKey),
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        l10n.ancWindow(
                          formatDate(context, start),
                          formatDate(context, end),
                        ),
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          StatusPill(
                            icon: icon,
                            label: label,
                            background: bg,
                            foreground: semantic.onStage,
                          ),
                          if (!today.isAfter(end))
                            TextButton.icon(
                              icon: const Icon(Icons.add),
                              label: Text(l10n.ancAddToVisits),
                              onPressed: () => showVisitDialog(
                                context,
                                ref,
                                initialDate: today.isBefore(start)
                                    ? start
                                    : today,
                                initialType: item.code,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }(),
          const SizedBox(height: AppSpacing.lg),
        ],
        Text(l10n.ancMyVisits, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.sm),
        if (visits.isEmpty) Text(l10n.ancNoVisits),
        if (upcoming.isNotEmpty) ...[
          Text(l10n.ancUpcoming, style: theme.textTheme.titleSmall),
          for (final v in upcoming) _VisitTile(visit: v),
        ],
        if (past.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(l10n.ancPast, style: theme.textTheme.titleSmall),
          for (final v in past.toList().reversed) _VisitTile(visit: v),
        ],
      ],
    );
  }
}

class _VisitTile extends ConsumerWidget {
  const _VisitTile({required this.visit});

  final AncVisitRow visit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final done = visit.completedDate;
    final details = [
      formatDate(context, visit.scheduledDate),
      if (done != null) l10n.ancDone(formatDate(context, done)),
      if (visit.notes != null) visit.notes!,
      if (visit.clinicianAdvice != null) visit.clinicianAdvice!,
    ];
    return Card(
      margin: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
      child: ListTile(
        leading: Icon(
          done != null ? Icons.check_circle : Icons.event,
          color: theme.colorScheme.primary,
        ),
        title: Text(visitTypeLabel(context, ref, visit.type)),
        subtitle: Text(details.join('\n')),
        isThreeLine: details.length > 1,
        trailing: PopupMenuButton<String>(
          tooltip: l10n.menu,
          onSelected: (action) async {
            final repo = ref.read(ancRepositoryProvider);
            switch (action) {
              case 'edit':
                await showVisitDialog(context, ref, visit: visit);
              case 'done':
                await _completeDialog(context, ref, visit);
              case 'delete':
                await repo.deleteVisit(visit.id);
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
            if (done == null)
              PopupMenuItem(value: 'done', child: Text(l10n.ancMarkDone)),
            PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
          ],
        ),
      ),
    );
  }
}

Future<void> _completeDialog(
  BuildContext context,
  WidgetRef ref,
  AncVisitRow visit,
) async {
  final l10n = AppLocalizations.of(context);
  final advice = TextEditingController(text: visit.clinicianAdvice);
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(l10n.ancMarkDone),
      content: TextField(
        controller: advice,
        maxLines: 3,
        decoration: InputDecoration(labelText: l10n.ancClinicianAdvice),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(c).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(c).pop(true),
          child: Text(l10n.save),
        ),
      ],
    ),
  );
  if (ok == true) {
    await ref
        .read(ancRepositoryProvider)
        .completeVisit(
          visit.id,
          completedOn: ref.read(todayProvider),
          clinicianAdvice: advice.text.trim().isEmpty
              ? null
              : advice.text.trim(),
        );
  }
  advice.dispose();
}

/// Add or edit a visit. Asks for notification permission on first use.
Future<void> showVisitDialog(
  BuildContext context,
  WidgetRef ref, {
  AncVisitRow? visit,
  LocalDate? initialDate,
  String? initialType,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => _VisitDialog(
      visit: visit,
      initialDate: initialDate,
      initialType: initialType,
    ),
  );
  if (saved == true && context.mounted) {
    await ensureNotificationPermission(context, ref);
  }
}

class _VisitDialog extends ConsumerStatefulWidget {
  const _VisitDialog({this.visit, this.initialDate, this.initialType});

  final AncVisitRow? visit;
  final LocalDate? initialDate;
  final String? initialType;

  @override
  ConsumerState<_VisitDialog> createState() => _VisitDialogState();
}

class _VisitDialogState extends ConsumerState<_VisitDialog> {
  late LocalDate _date =
      widget.visit?.scheduledDate ??
      widget.initialDate ??
      ref.read(todayProvider);
  late String _type = widget.visit?.type ?? widget.initialType ?? 'anc';
  late final _notes = TextEditingController(text: widget.visit?.notes);

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final today = ref.watch(todayProvider);
    final types = {...visitTypes, _type}.toList();
    return AlertDialog(
      title: Text(widget.visit == null ? l10n.ancAddVisit : l10n.ancEditVisit),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              contentPadding: EdgeInsetsDirectional.zero,
              leading: const Icon(Icons.calendar_month),
              title: Text(l10n.ancVisitDate),
              subtitle: Text(formatDate(context, _date)),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: today.addDays(-365).toDateTime(),
                  lastDate: today.addDays(3 * 365).toDateTime(),
                  initialDate: _date.toDateTime(),
                );
                if (picked != null) {
                  setState(() => _date = LocalDate.fromDateTime(picked));
                }
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownMenu<String>(
              label: Text(l10n.ancVisitType),
              initialSelection: _type,
              expandedInsets: EdgeInsetsDirectional.zero,
              dropdownMenuEntries: [
                for (final t in types)
                  DropdownMenuEntry(
                    value: t,
                    label: visitTypeLabel(context, ref, t),
                  ),
              ],
              onSelected: (v) => setState(() => _type = v ?? _type),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _notes,
              decoration: InputDecoration(labelText: l10n.ancNotes),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('visit-save'),
          onPressed: () async {
            final repo = ref.read(ancRepositoryProvider);
            final notes = _notes.text.trim().isEmpty
                ? null
                : _notes.text.trim();
            if (widget.visit == null) {
              await repo.addVisit(date: _date, type: _type, notes: notes);
            } else {
              await repo.updateVisit(
                widget.visit!.id,
                date: _date,
                type: _type,
                notes: notes,
              );
            }
            if (context.mounted) Navigator.of(context).pop(true);
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
