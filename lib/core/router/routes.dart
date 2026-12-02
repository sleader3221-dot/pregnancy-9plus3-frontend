/// Route paths. Notifications deep-link to these.
abstract final class Routes {
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const journey = '/journey';
  static const more = '/more';
  static const warningSigns = '/warning-signs';
  static const lock = '/lock';
  static const gallery = '/gallery';
  static const week = '/week';
  static const tips = '/tips';
  static const settings = '/settings';
  static const anc = '/anc';
  static const reminders = '/reminders';

  /// Log tab ("How are you today?").
  static const wellness = '/wellness';
  static const wellnessLog = '/wellness/log';
  static const birth = '/birth';
  static const postnatal = '/postnatal';

  /// Baby tab.
  static const child = '/child';
  static const immunisation = '/child/immunisation';
  static const growth = '/child/growth';
  static const milestones = '/child/milestones';
  static const privacy = '/privacy';
  static const summary = '/summary';

  static String weekPath(int week) => '/week/$week';

  /// Warning signs for a specific list (pregnancy, postnatal_mother, newborn_child).
  static String warningSignsFor(String list) => '$warningSigns?list=$list';
}
