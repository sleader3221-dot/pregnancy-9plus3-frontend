import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/content/content_repository.dart';
import '../../../core/db/providers.dart';
import '../../../domain/bp_thresholds.dart';
import '../data/health_repository.dart';

/// Mood choices on the "How are you today?" screen, with the stored score
/// (same 1–5 scale as earlier mood entries).
enum Mood {
  happy(5),
  calm(4),
  tired(2),
  sad(1);

  const Mood(this.score);
  final int score;
}

/// Unsaved entries on the log screen.
@immutable
class WellnessDraft {
  const WellnessDraft({
    this.systolic,
    this.diastolic,
    this.weightKg,
    this.symptoms = const {},
    this.mood,
    this.sleepHours,
    this.glasses = 0,
  });

  final int? systolic;
  final int? diastolic;
  final double? weightKg;
  final Set<String> symptoms;
  final Mood? mood;
  final int? sleepHours;
  final int glasses;

  bool get hasBp => systolic != null && diastolic != null;

  bool get isEmpty =>
      !hasBp &&
      weightKg == null &&
      symptoms.isEmpty &&
      mood == null &&
      sleepHours == null &&
      glasses == 0;

  WellnessDraft copyWith({
    int? systolic,
    int? diastolic,
    double? weightKg,
    Set<String>? symptoms,
    Mood? mood,
    int? sleepHours,
    int? glasses,
  }) => WellnessDraft(
    systolic: systolic ?? this.systolic,
    diastolic: diastolic ?? this.diastolic,
    weightKg: weightKg ?? this.weightKg,
    symptoms: symptoms ?? this.symptoms,
    mood: mood ?? this.mood,
    sleepHours: sleepHours ?? this.sleepHours,
    glasses: glasses ?? this.glasses,
  );
}

class WellnessLogController extends Notifier<WellnessDraft> {
  @override
  WellnessDraft build() => const WellnessDraft();

  void setBp(int systolic, int diastolic) =>
      state = state.copyWith(systolic: systolic, diastolic: diastolic);

  void setWeight(double kg) => state = state.copyWith(weightKg: kg);

  void toggleSymptom(String code) {
    final next = {...state.symptoms};
    if (!next.remove(code)) next.add(code);
    state = state.copyWith(symptoms: next);
  }

  void setMood(Mood mood) => state = state.copyWith(mood: mood);

  void setSleep(int hours) => state = state.copyWith(sleepHours: hours);

  /// Adds [delta] glasses to the current count (0–12). Applied to the
  /// latest state, so quick repeated taps all count.
  void stepGlasses(int delta) =>
      state = state.copyWith(glasses: (state.glasses + delta).clamp(0, 12));

  /// Saves every filled entry and returns the BP prompt to show.
  Future<BpPrompt> save() async {
    final d = state;
    final repo = ref.read(healthRepositoryProvider);
    var prompt = BpPrompt.none;
    if (d.hasBp) {
      await repo.addEntry(HealthEntryType.bp, {
        'systolic': d.systolic,
        'diastolic': d.diastolic,
      });
      prompt = ref
          .read(contentCatalogProvider)
          .config
          .bp
          .classify(d.systolic!, d.diastolic!, symptomCodes: d.symptoms);
    }
    if (d.weightKg != null) {
      await repo.addEntry(HealthEntryType.weight, {'kg': d.weightKg});
    }
    for (final code in d.symptoms) {
      await repo.addEntry(HealthEntryType.symptom, {'code': code});
    }
    if (d.mood != null) {
      await repo.addEntry(HealthEntryType.mood, {
        'score': d.mood!.score,
        'label': d.mood!.name,
      });
    }
    if (d.sleepHours != null) {
      await repo.addEntry(HealthEntryType.sleep, {'hours': d.sleepHours});
    }
    if (d.glasses > 0) {
      await repo.addEntry(HealthEntryType.hydration, {'glasses': d.glasses});
    }
    state = const WellnessDraft();
    return prompt;
  }
}

final wellnessLogProvider =
    NotifierProvider<WellnessLogController, WellnessDraft>(
      WellnessLogController.new,
    );

/// Latest BP and weight entries, newest first.
final latestMeasurementsProvider = StreamProvider<List<HealthEntry>>(
  (ref) => ref
      .watch(healthRepositoryProvider)
      .watchEntries(types: {HealthEntryType.bp, HealthEntryType.weight}),
);
