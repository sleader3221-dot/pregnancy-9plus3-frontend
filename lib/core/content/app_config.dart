import '../../domain/anc_schedule.dart';
import '../../domain/bp_thresholds.dart';
import '../../domain/uip_schedule.dart';

class EmergencyConfig {
  const EmergencyConfig({
    required this.emergencyNumber,
    this.mentalHealthHelpline,
    this.requiresReview = true,
  });

  factory EmergencyConfig.fromJson(Map<String, Object?> j) => EmergencyConfig(
    emergencyNumber: j['emergency_number']! as String,
    mentalHealthHelpline: j['mental_health_helpline'] as String?,
    requiresReview: j['requires_clinician_review'] != false,
  );

  final String emergencyNumber;

  /// TODO(clinical): null until a reviewed helpline number is configured.
  final String? mentalHealthHelpline;
  final bool requiresReview;
}

/// Every file under assets/config, parsed.
class AppConfig {
  const AppConfig({
    required this.uip,
    required this.anc,
    required this.bp,
    required this.emergency,
  });

  factory AppConfig.fromJson(Map<String, Map<String, Object?>> files) =>
      AppConfig(
        uip: UipSchedule.fromJson(files['uip_schedule']!),
        anc: AncSchedule.fromJson(files['anc_schedule']!),
        bp: BpThresholds.fromJson(files['bp_thresholds']!),
        emergency: EmergencyConfig.fromJson(files['emergency']!),
      );

  final UipSchedule uip;
  final AncSchedule anc;
  final BpThresholds bp;
  final EmergencyConfig emergency;
}
