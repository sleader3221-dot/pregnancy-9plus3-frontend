import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// Starts a phone call with the dialer (`tel:`). Overridden in tests.
class PhoneCaller {
  const PhoneCaller();

  /// Returns false if no dialer could be opened.
  Future<bool> call(String number) async {
    final cleaned = number.replaceAll(RegExp(r'[^0-9+]'), '');
    try {
      return await launchUrl(Uri(scheme: 'tel', path: cleaned));
    } on Exception {
      return false;
    }
  }
}

final phoneCallerProvider = Provider<PhoneCaller>((ref) => const PhoneCaller());
