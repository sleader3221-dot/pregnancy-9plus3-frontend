import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/providers.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/theme/app_spacing.dart';

/// Phone numbers: 3–15 digits, optional leading +.
bool isValidPhone(String value) =>
    RegExp(r'^\+?[0-9]{3,15}$').hasMatch(value.replaceAll(' ', ''));

Future<void> showEmergencyContactDialog(BuildContext context) =>
    showDialog<void>(
      context: context,
      builder: (_) => const EmergencyContactDialog(),
    );

class EmergencyContactDialog extends ConsumerStatefulWidget {
  const EmergencyContactDialog({super.key});

  @override
  ConsumerState<EmergencyContactDialog> createState() =>
      _EmergencyContactDialogState();
}

class _EmergencyContactDialogState
    extends ConsumerState<EmergencyContactDialog> {
  final _form = GlobalKey<FormState>();
  final _label = TextEditingController();
  final _phone = TextEditingController();
  var _primary = true;

  @override
  void dispose() {
    _label.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    await ref
        .read(profileRepositoryProvider)
        .addContact(
          label: _label.text.trim(),
          phone: _phone.text.replaceAll(' ', ''),
          isPrimary: _primary,
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.addEmergencyContact),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _label,
                decoration: InputDecoration(labelText: l10n.contactLabel),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.nameRequired : null,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9+ ]')),
                ],
                decoration: InputDecoration(labelText: l10n.contactPhone),
                validator: (v) =>
                    isValidPhone(v ?? '') ? null : l10n.phoneInvalid,
              ),
              CheckboxListTile(
                contentPadding: EdgeInsetsDirectional.zero,
                value: _primary,
                title: Text(l10n.contactPrimary),
                onChanged: (v) => setState(() => _primary = v ?? false),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
