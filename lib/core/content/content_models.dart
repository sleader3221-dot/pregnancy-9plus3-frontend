// Pure Dart models for assets/content (clinical text) — no Flutter imports.

typedef Json = Map<String, Object?>;

String _s(Json j, String k) => j[k]! as String;
List<Json> _list(Json j, String k) =>
    ((j[k] as List<Object?>?) ?? const []).cast<Json>();
bool _review(Json j) => j['requires_clinician_review'] == true;

/// Text for one pregnancy week (weeks 1–40), copied from the source PDF.
class WeekContent {
  const WeekContent({
    required this.week,
    required this.stage,
    required this.baby,
    required this.body,
    required this.checkups,
  });

  factory WeekContent.fromJson(Json j) => WeekContent(
    week: j['week']! as int,
    stage: _s(j, 'stage'),
    baby: _s(j, 'baby'),
    body: _s(j, 'body'),
    checkups: _s(j, 'checkups'),
  );

  final int week;

  /// early | middle | late
  final String stage;
  final String baby;
  final String body;
  final String checkups;
}

class TitledText {
  const TitledText({
    required this.key,
    required this.title,
    required this.body,
  });

  factory TitledText.fromJson(Json j) => TitledText(
    key: (j['key'] as String?) ?? '',
    title: _s(j, 'title'),
    body: _s(j, 'body'),
  );

  final String key;
  final String title;
  final String body;
}

/// Blocks stored once and shown on every week, plus intro and tips.
class SharedContent {
  const SharedContent({
    required this.blocks,
    required this.introTitle,
    required this.introSubtitle,
    required this.howCountedTitle,
    required this.howCounted,
    required this.rememberTitle,
    required this.remember,
    required this.tipsTitle,
    required this.tips,
    required this.labourSignsTitle,
    required this.labourSigns,
    required this.clinicalNoteTitle,
    required this.clinicalNote,
    required this.requiresReview,
  });

  factory SharedContent.fromJson(Json j) {
    final intro = j['intro']! as Json;
    return SharedContent(
      blocks: (j['blocks']! as Json).cast<String, String>(),
      introTitle: _s(intro, 'title'),
      introSubtitle: _s(intro, 'subtitle'),
      howCountedTitle: _s(intro, 'how_counted_title'),
      howCounted: _s(intro, 'how_counted'),
      rememberTitle: _s(intro, 'remember_title'),
      remember: _s(intro, 'remember'),
      tipsTitle: _s(j, 'tips_title'),
      tips: _list(j, 'tips').map(TitledText.fromJson).toList(),
      labourSignsTitle: _s(j, 'labour_signs_title'),
      labourSigns: _s(j, 'labour_signs'),
      clinicalNoteTitle: _s(j, 'clinical_note_title'),
      clinicalNote: _s(j, 'clinical_note'),
      requiresReview: _review(j),
    );
  }

  final Map<String, String> blocks;
  final String introTitle;
  final String introSubtitle;
  final String howCountedTitle;
  final String howCounted;
  final String rememberTitle;
  final String remember;
  final String tipsTitle;
  final List<TitledText> tips;
  final String labourSignsTitle;
  final String labourSigns;
  final String clinicalNoteTitle;
  final String clinicalNote;
  final bool requiresReview;

  String block(String key) => blocks[key]!;
}

class WarningItem {
  const WarningItem({
    required this.code,
    required this.text,
    this.mentalHealth = false,
    this.requiresReview = false,
  });

  factory WarningItem.fromJson(Json j) => WarningItem(
    code: _s(j, 'code'),
    text: _s(j, 'text'),
    mentalHealth: j['mental_health'] == true,
    requiresReview: _review(j),
  );

  final String code;
  final String text;
  final bool mentalHealth;
  final bool requiresReview;
}

/// The three warning-sign lists (rule S2/S3 single source of truth).
enum WarningListKind {
  pregnancy('pregnancy'),
  postnatalMother('postnatal_mother'),
  newbornChild('newborn_child');

  const WarningListKind(this.key);
  final String key;

  static WarningListKind fromKey(String? key) => values.firstWhere(
    (v) => v.key == key,
    orElse: () => WarningListKind.pregnancy,
  );
}

class WarningList {
  const WarningList({
    required this.kind,
    required this.title,
    required this.intro,
    required this.items,
    required this.requiresReview,
  });

  factory WarningList.fromJson(WarningListKind kind, Json j) => WarningList(
    kind: kind,
    title: _s(j, 'title'),
    intro: _s(j, 'intro'),
    items: _list(j, 'items').map(WarningItem.fromJson).toList(),
    requiresReview: _review(j),
  );

  final WarningListKind kind;
  final String title;
  final String intro;
  final List<WarningItem> items;
  final bool requiresReview;
}

class WarningSignsContent {
  const WarningSignsContent(this.lists);

  factory WarningSignsContent.fromJson(Json j) {
    final lists = j['lists']! as Json;
    return WarningSignsContent({
      for (final k in WarningListKind.values)
        k: WarningList.fromJson(k, lists[k.key]! as Json),
    });
  }

  final Map<WarningListKind, WarningList> lists;

  WarningList operator [](WarningListKind kind) => lists[kind]!;

  /// Every warning-sign code, for matching logged symptoms.
  Set<String> get allCodes => {
    for (final l in lists.values)
      for (final i in l.items) i.code,
  };

  WarningListKind? listFor(String code) {
    for (final l in lists.values) {
      if (l.items.any((i) => i.code == code)) return l.kind;
    }
    return null;
  }
}

class CodedText {
  const CodedText(this.code, this.text);

  factory CodedText.fromJson(Json j) => CodedText(_s(j, 'code'), _s(j, 'text'));

  final String code;
  final String text;
}

class SymptomContent {
  const SymptomContent({
    required this.common,
    required this.urgentList,
    required this.bpSymptomCodes,
  });

  factory SymptomContent.fromJson(Json j) => SymptomContent(
    common: _list(j, 'common').map(CodedText.fromJson).toList(),
    urgentList: WarningListKind.fromKey(j['urgent_list'] as String?),
    bpSymptomCodes: ((j['bp_symptom_codes'] as List<Object?>?) ?? const [])
        .cast<String>(),
  );

  final List<CodedText> common;
  final WarningListKind urgentList;
  final List<String> bpSymptomCodes;
}

class Myth {
  const Myth(this.myth, this.fact);
  final String myth;
  final String fact;
}

class MythsContent {
  const MythsContent({required this.title, required this.items});

  factory MythsContent.fromJson(Json j) => MythsContent(
    title: _s(j, 'title'),
    items: _list(
      j,
      'items',
    ).map((i) => Myth(_s(i, 'myth'), _s(i, 'fact'))).toList(),
  );

  final String title;
  final List<Myth> items;
}

class VaccineLabels {
  const VaccineLabels({required this.labels, required this.ancLabels});

  factory VaccineLabels.fromJson(Json j) => VaccineLabels(
    labels: (j['labels']! as Json).cast<String, String>(),
    ancLabels: ((j['anc_labels'] as Json?) ?? const {}).cast<String, String>(),
  );

  final Map<String, String> labels;
  final Map<String, String> ancLabels;

  String label(String key) => labels[key] ?? ancLabels[key] ?? key;
}

/// A titled section of reviewed text (postnatal information).
class ContentSection {
  const ContentSection({required this.title, required this.body});

  factory ContentSection.fromJson(Json j) =>
      ContentSection(title: _s(j, 'title'), body: _s(j, 'body'));

  final String title;
  final String body;
}

/// Milestones for one age band ("many children can…").
class MilestoneBand {
  const MilestoneBand({required this.months, required this.items});

  factory MilestoneBand.fromJson(Json j) => MilestoneBand(
    months: j['months']! as int,
    items: _list(j, 'items').map(MilestoneItem.fromJson).toList(),
  );

  final int months;
  final List<MilestoneItem> items;
}

class MilestoneItem {
  const MilestoneItem({
    required this.code,
    required this.domain,
    required this.text,
  });

  factory MilestoneItem.fromJson(Json j) => MilestoneItem(
    code: _s(j, 'code'),
    domain: _s(j, 'domain'),
    text: _s(j, 'text'),
  );

  final String code;

  /// movement | language | social | learning
  final String domain;
  final String text;
}

/// All clinical text for one language.
class ContentBundle {
  const ContentBundle({
    required this.language,
    required this.weeks,
    required this.shared,
    required this.warnings,
    required this.symptoms,
    required this.myths,
    required this.vaccines,
    required this.postnatal,
    required this.milestones,
    required this.reviewFlags,
  });

  factory ContentBundle.fromJson(String language, Map<String, Json> files) {
    Json f(String name) => files[name]!;
    return ContentBundle(
      language: language,
      weeks: _list(f('weeks'), 'weeks').map(WeekContent.fromJson).toList()
        ..sort((a, b) => a.week.compareTo(b.week)),
      shared: SharedContent.fromJson(f('shared_blocks')),
      warnings: WarningSignsContent.fromJson(f('warning_signs')),
      symptoms: SymptomContent.fromJson(f('symptoms')),
      myths: MythsContent.fromJson(f('myths')),
      vaccines: VaccineLabels.fromJson(f('vaccines')),
      postnatal: _list(
        f('postnatal'),
        'sections',
      ).map(ContentSection.fromJson).toList(),
      milestones: _list(
        f('milestones'),
        'bands',
      ).map(MilestoneBand.fromJson).toList(),
      reviewFlags: {for (final e in files.entries) e.key: _review(e.value)},
    );
  }

  final String language;
  final List<WeekContent> weeks;
  final SharedContent shared;
  final WarningSignsContent warnings;
  final SymptomContent symptoms;
  final MythsContent myths;
  final VaccineLabels vaccines;
  final List<ContentSection> postnatal;
  final List<MilestoneBand> milestones;

  /// Folder name → requires_clinician_review.
  final Map<String, bool> reviewFlags;

  bool pendingReview(String folder) => reviewFlags[folder] ?? true;

  /// Week content, clamped to 1–40 (weeks 41–42 show week 40).
  WeekContent week(int displayWeek) => weeks[displayWeek.clamp(1, 40) - 1];
}
