/// Compile-time build flags, passed with `--dart-define`.
abstract final class BuildConfig {
  /// Demo build: fictional seed data and "Pending clinical review" badges.
  static const bool demoBuild = bool.fromEnvironment('DEMO_BUILD');

  /// Optional cloud sync. The standalone build never sets this.
  static const bool syncEnabled = bool.fromEnvironment('SYNC_ENABLED');

  /// Review badges show in debug and demo builds (rule S9).
  static bool get showReviewBadges {
    var debug = false;
    assert(() {
      debug = true;
      return true;
    }());
    return debug || demoBuild;
  }
}
