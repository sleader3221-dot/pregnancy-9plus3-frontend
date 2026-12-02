# SPEC.md — Pregnancy 9+3 Care App (detailed spec moved from CLAUDE.md)

## 2. Product scope (maps to the Phase-1 deck)

| Module | Deck slide | MVP | Notes |
|---|---|---|---|
| Onboarding: language → privacy notice → consent → LMP/EDD → profile → optional history | 7, 14 | ✅ | Collect only what is needed; explain why for each field |
| Home: greeting, stage (week/trimester or child age), next visit, today's check-in, quick access | 6 | ✅ | |
| Pregnancy week cards (weeks 1–42) + ANC calendar | 9 | ✅ | Content from PDF → JSON |
| Maternal wellness log: BP, weight, symptoms, mood, sleep, hydration, meals | 10 | ✅ | Trends with fl_chart |
| Warning signs + urgent pathway | 12 | ✅ | Pregnancy, postnatal mother, newborn/child lists |
| Birth transition: birth details → switch to postnatal + child mode | 5 | ✅ | |
| Postnatal recovery: PNC visits, breastfeeding, mood check, family planning info | 10 | ✅ | |
| Child: UIP immunisation tracker, growth (WHO), milestones (0–36 m) | 11 | ✅ | Corrected age for preterm |
| Reminders with user-controlled frequency and priority | 4, 18 | ✅ | Alert-fatigue control |
| Privacy centre: view / export / delete, app lock | 16 | ✅ | |
| 3rd-birthday care-journey summary (PDF export) | 14 | ✅ | |
| Care-team (ASHA/ANM) view + de-identified analytics | 13 | ⚙️ optional | Only when `SYNC_ENABLED=true` |
| Audio playback of content, SMS fallback | 4 | 🔜 roadmap | |
| ABDM / ABHA linking | — | 🔜 roadmap | Needs NHA sandbox certification; do not build now |

**Out of scope (never build):** symptom checkers, AI chat diagnosis, dose calculators,
gender prediction, any "risk score" shown to the mother.

---

## 5. Design system

### 5.1 Extract the real deck palette (do this first)
1. Place the deck at `design/source/Pregnancy_9plus3_HealthHack_Phase1_Presentation.pptx`.
2. Write `tool/extract_pptx_theme.dart`. It unzips the deck, parses `ppt/theme/theme*.xml`
   (`a:clrScheme`: dk1, lt1, dk2, lt2, accent1–6, hlink) and every `a:srgbClr val` in
   `ppt/slides/*.xml`, counts how often each colour appears, and reads `a:latin typeface`
   font names.
3. Output `design/tokens.json` and generate `lib/core/theme/app_colors.dart`.
4. Map them: the most-used accent → `primary`, second → `secondary`, deck background →
   `surface`, deck dark text → `onSurface`.
5. Use `ColorScheme.fromSeed` **only** to fill missing tonal roles. Then override with the
   extracted exact values.

### 5.2 Fallback palette (use only if extraction fails; replace later)
| Token | Hex | Use |
|---|---|---|
| primary | `#B5446E` | Brand, main buttons |
| onPrimary | `#FFFFFF` | |
| secondary | `#2A7F7A` | Child module, success states |
| tertiary | `#E8955A` | Highlights, today card |
| surface | `#FFF8F6` | Backgrounds |
| onSurface | `#2B1A20` | Body text |
| **danger** | `#C62828` | **Warning signs ONLY — never decorative** |
| onDanger | `#FFFFFF` | |
| caution | `#F9A825` | Overdue reminders (always paired with icon + text) |

### 5.3 Semantic and accessibility rules
- Stage colours as a `ThemeExtension`: pregnancy, birth, infant (0–12 m), toddler (1–3 y).
  These match the deck's 9+3 journey (slide 5).
- Contrast ≥ 4.5:1 for body text, ≥ 3:1 for large text and icons. Add a test that checks token pairs.
- Touch targets ≥ 48 dp. Body text 16 sp minimum. Layouts must work at 200 % text scale.
- Never use colour alone for meaning. Always pair it with an icon and a word.
- Full RTL support for Urdu: use `EdgeInsetsDirectional`/`AlignmentDirectional` everywhere.
- Spacing scale 4/8/12/16/24/32. Corner radius 16 for cards, 28 for main buttons.
- Motion: 200–300 ms, and respect the system "reduce motion" setting. The warning-signs route
  has no transition animation.
- Dark mode is supported, but the danger colour must stay distinguishable in it.

### 5.4 Key screens (from deck mockups)
- **Home (slide 6):** "Hello, {name} ♡" → stage card ("Week 24 · 2nd trimester", or
  "Aarav · 7 months") → Next visit card ("ANC appointment · in 3 days") → Today
  (hydration · mood check · rest) → quick access grid (My health · Baby · Reminders) →
  red Warning-signs card.
- **Week card (PDF layout):** week header → cards: Baby this week · Your body · Eat well ·
  Appointments · Healthy habit · Movements · Warning signs. Each card expands for detail.
- **Dashboard (slide 8):** Your stage · Next care · Wellness · Mother & baby · Child
  tracker · Care team (care-team card only when sync is enabled).

---

## 6. Data model (Drift tables)

All tables have: `id` (UUID text), `createdAt`, `updatedAt`, `deletedAt` (soft delete,
so sync works later), `source` (`self` | `clinician` | `asha`).

- `user_profile` — displayName, ageYears, district, state, language, phone (optional)
- `consent_record` — consentVersion, purposes (json), grantedAt, withdrawnAt
- `pregnancy` — lmpDate?, eddLmp?, eddClinician?, eddSource, gravida?, para?, status
  (`ongoing` | `delivered` | `ended`), outcomeDate?
- `medical_history` — conditions, allergies, reportedMedicines, previousComplications (all optional)
- `anc_visit` — scheduledDate, completedDate?, type, notes, clinicianAdvice
- `health_entry` — type (`bp`|`weight`|`symptom`|`test_result`|`sleep`|`mood`|`hydration`|`meal`),
  valueJson, recordedAt
- `reminder` — kind, refId, dueAt, priority (`critical`|`normal`|`low`), status, snoozedUntil
- `birth_record` — dateOfBirth, gestationalAgeWeeksAtBirth, gestationalAgeDaysAtBirth,
  birthWeightGrams, sex, deliveryPlace, deliveryType
- `child` — name, dateOfBirth, sex, birthRecordId
- `immunisation_dose` — childId (or pregnancyId for Td), vaccineCode, doseNumber,
  givenDate?, batchNo?, place?, recordedFromCard (bool)
- `growth_measurement` — childId, measuredOn, weightKg?, lengthHeightCm?, headCircumferenceCm?
- `milestone_observation` — childId, milestoneCode, observedOn, status (`yes`|`not_yet`|`unsure`)
- `emergency_contact` — label, phone, isPrimary
- `audit_log` — action, entity, entityId, at (local only; for privacy transparency)

Migrations: every schema change bumps `schemaVersion` and has a migration test
(`drift_dev` schema dumps in `drift_schemas/`).

---

## 7. Domain logic (exact rules — implement and test exactly)

### 7.1 Pregnancy dates
- `eddFromLmp = lmp + 280 days`.
- `activeEdd = eddClinician ?? eddLmp` (rule S5). Show the source in the UI.
- `gestationalAgeDays = 280 - (activeEdd - today).inDays`. Display it as `"{w}w {d}d"`, where
  w = days ~/ 7 and d = days % 7.
- **Week shown to the user** = `w + 1`. Days 0–6 = "Week 1", which matches the PDF counting
  from the LMP.
- Trimester (by PDF headings): weeks 1–13 = 1st (early), 14–27 = 2nd (middle),
  28 onward = 3rd (late).
- Week content clamps at week 40. Weeks 41–42 show the week-40 content plus a
  "past due date — follow your hospital's plan" banner. After 42w 0d, show a persistent
  "Contact your maternity unit" card.
- Validation: the LMP cannot be in the future or more than 44 weeks ago. Reject it with a
  friendly message.
- **Movement block by displayed week:** weeks 1–19 → `movement_early`; 20–23 →
  `movement_starting`; ≥ 24 → `movement_monitor` (rule S4).

### 7.2 Child age
- `chronologicalAge = today - dateOfBirth`, shown in days → weeks → months → years as appropriate.
- **Corrected age** applies if gestational age at birth < 37w0d: `correctedAge =
  chronologicalAge - (280 - gaAtBirthDays)`. Use it **only for growth and milestones** and
  only until 24 months chronological age. Show both ages.
- **Vaccines always use chronological age.**
- At 36 months: trigger the 3rd-birthday journey summary (PDF) and the routine-services
  message. The app stays usable in read-only "history" mode afterwards.

### 7.3 Immunisation engine
- Input: `assets/config/uip_schedule.json`. Output per dose: `upcoming` (due within 14 days),
  `due`, `overdue` (past due + grace window), `given`, `not_applicable` (e.g. JE outside
  endemic districts).
- Dependencies between doses (e.g. dose 2 needs dose 1 given) come from `minIntervalDays`
  in the config. Never hard-code them.
- If a dose passes its `upperAgeLimit`, show "Ask your health worker" and do not calculate
  a catch-up schedule (rule S1).

### 7.4 Growth engine
- WHO Child Growth Standards LMS tables (0–36 m) in `assets/config/who_growth/`.
- `z = ((value / M)^L - 1) / (L * S)` (for L ≠ 0). Interpolate linearly between ages.
- The UI shows a curve with bands, not labels like "underweight". Points outside ±2 SD show
  the neutral text "Discuss this measurement at your next visit" (rule S1).

### 7.5 BP and symptom prompts
- Thresholds live in `assets/config/bp_thresholds.json` (`requires_clinician_review: true`).
  Seed values for review: ≥ 140 systolic or ≥ 90 diastolic → "Contact your clinic today";
  ≥ 160 or ≥ 110, or any BP reading together with headache/vision symptoms → full
  warning-sign screen.
- Logging any symptom that matches a warning-sign code immediately opens the warning-sign screen.

### 7.6 Reminders
- Notification channels: `critical` (warning-sign follow-ups, overdue vaccines), `care`
  (visits, doses), `wellness` (check-ins, user can turn these off).
- Ask for `POST_NOTIFICATIONS` at the moment of first need, with an explanation, not at app start.
- Use inexact scheduling by default. Avoid the `SCHEDULE_EXACT_ALARM` permission unless the
  user turns on "exact time" for medicine reminders.
- Reschedule all reminders on boot (`RECEIVE_BOOT_COMPLETED`), on timezone change, and on
  app start (idempotent).
- Quiet hours default 21:00–07:00 (user-editable). Critical reminders also respect quiet hours.
- Cap: at most 3 non-critical notifications per day. Merge the rest into one digest
  (alert-fatigue control, slide 18).
- Tapping a notification deep-links via `go_router` to the exact screen.

---

## 8. Clinical content

### 8.1 Pregnancy week content (from the team's PDF "Your Pregnancy, Week by Week")
`assets/content/weeks/{lang}.json`:
```json
{
  "version": "2026-12-01",
  "requires_clinician_review": true,
  "weeks": [
    { "week": 24, "stage": "middle",
      "baby": "…", "body": "…", "checkups": "…" }
  ]
}
```
Shared blocks, stored **once** in `shared_blocks/{lang}.json` and shown on every week:
`food`, `healthy_habits`, `warning_signs_pregnancy`, `reassurance`, `myths`,
`movement_early`, `movement_starting`, `movement_monitor`, plus the "Helpful tips for every
week" section (eat a variety, supplements only as advised, medicines, moving safely,
appointments, vaccines, sex and rest).

Copy the English text faithfully from the PDF. Do not paraphrase clinical sentences.
Translations are drafted, then marked `translation_reviewed: false` until a native speaker
and a clinician approve them.

### 8.2 Warning signs (single source of truth — the deck's slide 12 must match this)
`warning_signs/{lang}.json`, three lists:
- **pregnancy** (from PDF p.43): vaginal bleeding; severe or persistent abdominal pain;
  gush or continuous trickle of fluid; reduced or absent baby movements once a pattern is
  established; severe headache, blurred vision, sudden swelling of face/hands, or pain under
  the ribs; fever ≥ 38 °C, fainting, chest pain or severe breathlessness; regular painful
  contractions before 37 weeks; seizures.
- **postnatal_mother** (`requires_clinician_review: true`, draft): heavy bleeding or large
  clots; fever or foul-smelling discharge; severe headache or vision changes; fits; severe
  abdominal pain; breathing difficulty; painful swollen leg; red, painful breast with fever;
  thoughts of self-harm or harming the baby; feeling unable to cope.
- **newborn_child** (`requires_clinician_review: true`, draft, align with IMNCI): not
  feeding well; convulsions; fast or difficult breathing; chest indrawing; fever or cold to
  touch; very sleepy or hard to wake; yellow palms/soles or jaundice in the first day;
  umbilical redness or pus; vomiting everything; blood in stool.

Mental-health items show the configured helpline from `emergency.json`
(`requires_clinician_review: true`). Do not hard-code numbers.

### 8.3 UIP schedule seed — `assets/config/uip_schedule.json`
`requires_clinician_review: true`. Verify against the latest MoHFW National Immunisation
Schedule before release.
- **Pregnant women:** Td-1 early in pregnancy; Td-2 four weeks after Td-1; Td-booster if
  vaccinated within the last 3 years.
- **Birth:** BCG; OPV-0 (bOPV); Hepatitis B birth dose (within 24 hours).
- **6 weeks:** Pentavalent-1, OPV-1, fIPV-1, Rotavirus-1, PCV-1.
- **10 weeks:** Pentavalent-2, OPV-2, Rotavirus-2.
- **14 weeks:** Pentavalent-3, OPV-3, fIPV-2, Rotavirus-3, PCV-2.
- **9–12 months:** MR-1, JE-1 (endemic districts only), PCV-Booster, Vitamin A (1st dose).
- **16–24 months:** MR-2, JE-2 (endemic only), DPT Booster-1, OPV Booster, Vitamin A (2nd).
- **Vitamin A** every 6 months after that until age 5. Show doses up to 36 months only.
- Doses after age 3 (DPT Booster-2 at 5 years, Td at 10/16 years) are listed in the
  3-year summary as "next steps", not tracked.

Schema per dose: `code`, `labelKey`, `target` (`pregnancy`|`child`), `dueAgeDays`,
`windowEndDays`, `upperAgeLimitDays?`, `minIntervalDays?`, `dependsOn?`, `endemicOnly`,
`route` (display only).

### 8.4 ANC / PNC schedule — `anc_schedule.json`
Common timings from the PDF: first-trimester screening 11w0d–13w6d; anatomy scan 18–22 w;
gestational diabetes screening 24–28 w. Add India-specific ANC and PNC visit timings only
after clinician review (`TODO(clinical)`). The user can always edit dates their clinic gives them.

### 8.5 Milestones
`milestones/{lang}.json`, by age band (2, 4, 6, 9, 12, 18, 24, 36 months), across domains:
movement · language · social · learning. Show them as "many children can…", never as a
pass/fail result. A "Not yet" answer suggests talking to a health worker at the next visit.
`requires_clinician_review: true`.

### 8.6 `tool/check_content.dart` (runs in CI and as a pre-build step)
- Validates every JSON file against its schema, checks that all language files have identical
  keys, that weeks 1–40 are all present, and that every warning-sign list is non-empty.
- Fails release builds when unreviewed items exist (rule S9), unless
  `--dart-define=DEMO_BUILD=true`.

---

## 9. Privacy and security (India DPDP Act 2023 aligned)

- **Consent:** versioned, purpose-specific (core use / reminders / optional sync / optional
  de-identified analytics), stored in `consent_record`. Withdrawal is as easy as granting.
- **Data minimisation:** phone, history and district are optional. Explain the purpose next
  to each field.
- **Children's data:** the parent/guardian creates and controls the child profile. No
  tracking or profiling of children.
- **Encryption at rest:** SQLCipher database. The key is generated on first launch and stored
  in the Android Keystore via `flutter_secure_storage`.
- **App lock:** optional fingerprint/face or PIN. Locks after 2 minutes in the background.
  The warning-signs screen is **reachable from the lock screen** (rule S2).
- **Rights:** view all data; export it (JSON + PDF); delete everything (wipe DB, keys,
  notifications), with confirmation.
- **No personal data in logs.** Release builds strip debug logs.
- `android:allowBackup="false"`, or exclude the DB from backup via `data_extraction_rules.xml`.
- **Optional sync (only when enabled):** Supabase with Row-Level Security on every table.
  Roles: `mother` (own rows), `asha` (assigned beneficiaries with active consent), `analyst`
  (aggregated views only, with suppression for small counts under 10). Use the region
  closest to India. Never use the service-role key in the app.

---

## 11. Testing strategy (Definition of Done needs all green)

- **Unit (domain, 100 %):** EDD/GA (leap years, LMP on 29 Feb, clinician override, 42+
  weeks, future LMP rejected); trimester boundaries at 13w6d / 14w0d / 27w6d / 28w0d;
  corrected age (born 32w, 34w, 36w6d, 37w0d → none); vaccine statuses across every dose
  window; WHO z-score against known reference values; reminder cap and quiet hours.
- **Widget:** warning-signs button present on every main screen; it opens offline; it is
  reachable from the lock screen; danger colour is used only by warning widgets
  (lint/test over the widget tree).
- **Golden tests:** Home, Week card, Warning signs, Vaccine tracker, in en + ur (RTL), at
  1.0× and 2.0× text scale, light + dark.
- **Accessibility:** `meetsGuideline(textContrastGuideline)`,
  `androidTapTargetGuideline`, `labeledTapTargetGuideline` on key screens.
- **Integration:** onboarding → week 24 home → log BP → record birth → child mode →
  mark vaccine → export data → delete all.
- **Manual release checklist:** fresh install on a low-end phone (2–3 GB RAM), airplane mode
  throughout, reboot to confirm reminders survive, cold start under ~2 s.

---

## 12. Demo data (fictional, `DEMO_BUILD` only)

- Mother "Meera", 26, Kalaburagi district, Kannada + English, LMP set so today = week 24,
  next ANC in 3 days, two weeks of BP/weight/mood logs.
- A second demo profile switch: child "Aarav", 7 months, born at 35 weeks (shows corrected
  age), some vaccines given, one overdue (shows overdue state).
- A "Reset demo" button in settings.

---

