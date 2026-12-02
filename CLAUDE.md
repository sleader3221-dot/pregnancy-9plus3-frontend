# CLAUDE.md — Pregnancy 9+3 Care App

> Team FIRST STEP · Khaja Bandanawaz University · HealthHack 3.0 · Team ID HH-VITB-JHU-2027-00346
> Goal: a **standalone, offline-first Android APK** that supports one family from pregnancy
> to the child's 3rd birthday. It works fully with no server and no internet. Cloud sync is
> an optional add-on behind a build flag.

---

Detailed spec: read only the docs/SPEC.md section needed for the current phase.

---

## 0. How you (Claude) must work in this repo

1. **Plan first.** For any task larger than one file, write a short plan (files to create or
   change, tests to add) before editing. For multi-step work, keep a checklist in `docs/PROGRESS.md`.
2. **Use the Dart & Flutter MCP server** for analysis, tests, formatting, hot reload and
   widget-tree or screenshot inspection. Do not guess at errors. Read the analyzer output.
3. **After every change:** `dart format .` → `flutter analyze` (must be **zero issues**) →
   `flutter test`. Do not report a task done if any of these fail.
4. **Do not add a package** without stating why, checking it is actively maintained on
   pub.dev, and using `flutter pub add <name>` (never hand-type versions).
5. **Never invent clinical content.** All medical text, schedules and thresholds come only from
   `assets/content/` and `assets/config/`. If something is missing, add a `TODO(clinical)`
   and stop. Do not fill it from memory.
6. **Never hard-code colours, text sizes, spacing or user-facing strings.** Use theme tokens
   and ARB localisation keys.
7. Keep commits small and conventional (`feat:`, `fix:`, `test:`, `chore:`).
8. When unsure about a product decision, ask. When unsure about a technical one, pick the
   simpler option and note it in `docs/DECISIONS.md`.

---


## 1. Non-negotiable safety rules (highest priority — override everything else)

- **S1 — No diagnosis, no prescribing.** The app informs, reminds and records. It never says
  "you have X", never suggests a dose, never says "this is normal" about a reported symptom.
- **S2 — Warning signs are always one tap away.** A persistent "Warning signs" entry is on
  Home and in the app bar on every main screen. It opens **offline**, with no login wait,
  no network, and no animations that delay it.
- **S3 — Never delay emergency help.** Every danger-sign screen shows: "Do not wait for the
  app — go to the hospital / call now", plus one-tap call buttons for the user's saved
  emergency contacts and the configured emergency number (`assets/config/emergency.json`,
  default 108). Use `url_launcher` with `tel:`.
- **S4 — Reduced fetal movement (from week 24):** always the message "If movements are less
  than usual, stopped or changed, contact your maternity unit immediately. Do not wait until
  the next day." Never show "less space" reassurance.
- **S5 — Clinician-confirmed values win.** A clinician-entered EDD or scan date always
  overrides the LMP calculation. Show which source is in use.
- **S6 — The vaccination card / MCP card is the official record.** The app's dose list is a
  personal tracker and says so.
- **S7 — Demo data is fictional only** (seed user "Meera", week 24). Never ship real personal
  data in the repo, tests or screenshots.
- **S8 — Every content screen carries the footer:** "Educational information, not a
  diagnosis. Follow your doctor, nurse or ASHA's advice."
- **S9 — Content flagged `requires_clinician_review: true`** shows a small "Pending clinical
  review" badge in debug/demo builds. Release builds refuse to compile
  (`tool/check_content.dart` fails CI) unless every item is reviewed or explicitly
  allow-listed for the hackathon demo.

---


## 3. Tech stack

| Layer | Choice | Why |
|---|---|---|
| Framework | Flutter (latest stable), Dart ≥ 3.9 | One codebase, custom pixel-exact UI, Dart MCP support |
| Design | Material 3, custom `ThemeExtension`s | Tokens from the deck |
| State | `flutter_riverpod` + `riverpod_annotation` / `riverpod_generator` | Testable, compile-safe |
| Navigation | `go_router` | Deep links from notifications |
| Models | `freezed` + `json_serializable` | Immutable, safe JSON |
| Local DB | `drift` + `drift_flutter`, encrypted with SQLCipher (`sqlcipher_flutter_libs`) | Offline-first, typed SQL, migrations |
| Secrets | `flutter_secure_storage` (DB key stored in Android Keystore) | |
| App lock | `local_auth` (fingerprint/face) with a PIN fallback | Shared phones |
| Notifications | `flutter_local_notifications` + `timezone` + `flutter_timezone` | Offline reminders |
| Permissions | `permission_handler` | Android 13+ notification permission |
| Charts | `fl_chart` | Wellness trends, growth curves |
| i18n | `flutter_localizations`, `intl`, ARB files | en, kn, hi, ur (RTL) |
| Export | `pdf` + `printing`, `share_plus`, `path_provider` | Data export and 3-year summary |
| Calls / links | `url_launcher` | Emergency calls |
| Optional sync | `supabase_flutter` | Only if `--dart-define=SYNC_ENABLED=true` |
| Dev | `build_runner`, `flutter_lints` (or `very_good_analysis`), `mocktail`, `integration_test` | |

**Fonts are bundled in `assets/fonts/`; nothing is downloaded at runtime:** Noto Sans,
Noto Sans Kannada, Noto Sans Devanagari, Noto Naskh Arabic (Urdu). If the deck uses a
specific font and its licence allows bundling, use it for headings.

**No analytics, ads or crash SDKs in the standalone build.** Zero network calls unless sync
is enabled. Verify with `grep` that no `http`/`dio` calls exist outside `lib/sync/`.

---


## 4. Architecture

Feature-first, with three layers per feature. Dependencies only point inward:
`presentation → domain → data`.

```
lib/
  main.dart                     # bootstrap: secure storage → DB → notifications → app
  app.dart                      # MaterialApp.router, theme, locales
  core/
    theme/                      # app_colors.dart, app_typography.dart, app_spacing.dart,
                                # app_theme.dart, semantic_colors.dart (ThemeExtension)
    l10n/                       # ARB files: app_en.arb, app_kn.arb, app_hi.arb, app_ur.arb
    router/                     # go_router config, route names
    db/                         # drift database, tables, DAOs, migrations, encryption setup
    notifications/              # scheduler, channels, boot rescheduling
    content/                    # loaders for assets/content + validation
    clock/                      # Clock abstraction (inject for tests) — never call DateTime.now() directly
    security/                   # app lock, key management
    widgets/                    # shared components (cards, warning banner, footer, buttons)
  domain/
    pregnancy_dates.dart        # EDD, gestational age, trimester — pure functions
    child_age.dart              # chronological + corrected age
    immunisation_engine.dart    # due/overdue/upcoming from UIP config
    growth_engine.dart          # WHO z-score from LMS tables
    reminder_planner.dart       # turns schedule into reminder list
  features/
    onboarding/  home/  pregnancy/  anc/  wellness/  warning_signs/
    birth/  postnatal/  child_immunisation/  child_growth/  child_milestones/
    reminders/  privacy/  summary/  settings/
      └── each: data/  domain/  presentation/ (screens, widgets, controllers)
  sync/                         # optional Supabase layer, compiled in only when enabled
assets/
  content/   weeks/{en,kn,hi,ur}.json, shared_blocks/{lang}.json,
             warning_signs/{lang}.json, postnatal/{lang}.json, milestones/{lang}.json,
             myths/{lang}.json
  config/    uip_schedule.json, anc_schedule.json, bp_thresholds.json, emergency.json,
             who_growth/{wfa,lhfa,hcfa}_{boys,girls}.json
  fonts/  images/  icons/
tool/
  extract_pptx_theme.dart       # pulls colours and fonts from the deck
  check_content.dart            # validates all JSON + clinician-review flags
docs/
  PROGRESS.md  DECISIONS.md  CLINICAL_REVIEW.md  PRIVACY.md
```

**Rules:**
- Domain code is pure Dart with no Flutter imports and 100 % unit-test coverage.
- All time logic uses an injected `Clock`, local dates only (`Asia/Kolkata`), no `DateTime`
  arithmetic on timestamps for day counts. Use date-only values to avoid daylight-saving
  and midnight bugs.
- Widgets never touch the DB directly. They go widget → controller (Riverpod) → repository → DAO.

---


## 10. Android build configuration

- `applicationId`: `in.firststep.pregnancy93` · app name "9+3 Care".
- Keep Flutter's default `minSdk` (do not lower it). Set `targetSdk` to the latest level
  Google Play requires.
- Permissions (only these): `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`, `USE_BIOMETRIC`,
  `INTERNET` (sync flavour only).
- Flavours via `--dart-define`: `DEMO_BUILD`, `SYNC_ENABLED`, `SUPABASE_URL`,
  `SUPABASE_ANON_KEY` (sync flavour only, never committed).
- Release signing: `android/key.properties` + keystore stored **outside the repo**. Both go
  in `.gitignore`.
- R8 shrinking on. Keep rules for plugins as needed (check release build on a real device).
- Adaptive launcher icon and splash in brand colours (`flutter_launcher_icons`,
  `flutter_native_splash`).

### Commands
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart run tool/extract_pptx_theme.dart
dart run tool/check_content.dart
dart format . && flutter analyze && flutter test
flutter test integration_test            # on emulator or device
# Hackathon demo APK (standalone, fictional data, review badges visible)
flutter build apk --release --split-per-abi --dart-define=DEMO_BUILD=true
# Single universal APK for easy sharing with judges
flutter build apk --release --dart-define=DEMO_BUILD=true
# Play Store bundle (later)
flutter build appbundle --release
```
Output: `build/app/outputs/flutter-apk/`.

---


## 13. Build phases (do them in order; tick them off in `docs/PROGRESS.md`)

1. Scaffold: `flutter create --org in.firststep --platforms android pregnancy93`, lints,
   folder structure, Clock, router, empty screens.
2. Design system: pptx extraction → tokens → theme → `/gallery` debug screen showing every
   component + contrast test.
3. Content pipeline: PDF → weeks JSON + shared blocks, warning signs, UIP config, validator tool.
4. Encrypted DB + repositories + migrations test.
5. Onboarding + consent + Home + week cards + warning signs (safety rules S1–S8 verified).
6. ANC calendar + reminders engine + notifications.
7. Wellness logs + charts + BP prompts.
8. Birth transition + postnatal + child immunisation + growth + milestones.
9. Privacy centre (app lock, export, delete) + 3-year summary PDF.
10. Localisation kn/hi/ur + RTL goldens.
11. Hardening: accessibility, performance, low-end device test, release signing, APK build.
12. (Optional) Supabase sync + ASHA dashboard + de-identified analytics views.


## 14. Definition of Done (every feature)
- [ ] `flutter analyze` → 0 issues; all tests pass; new logic has tests
- [ ] All strings in ARB (en + placeholders for kn/hi/ur); works in RTL
- [ ] Only theme tokens used; contrast and tap-target tests pass
- [ ] Works fully offline; no new network calls outside `lib/sync/`
- [ ] Safety rules S1–S9 still hold (warning signs reachable, footer present)
- [ ] Clinical text only from assets, with review flags respected
- [ ] `docs/PROGRESS.md` updated
