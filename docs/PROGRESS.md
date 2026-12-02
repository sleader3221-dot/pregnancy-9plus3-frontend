# PROGRESS — Pregnancy 9+3 Care App

Legend: [x] done · [ ] to do. Plans are max 5 lines per phase.

## Step 0 — Setup
- [x] CLAUDE.md split → docs/SPEC.md
- [x] Flutter project created (android only)
- [x] PROGRESS.md created

## Phase 1 — Scaffold (lints, folders, Clock, router, screens)
Plan: strict lints · folder tree · LocalDate + Clock (FixedClock for tests) · BuildConfig flags ·
gen-l10n (en/kn/hi/ur) · go_router (warning signs = no transition) · smoke + date tests.
- [x] done

## Phase 2 — Design system (pptx extraction → tokens → theme → /gallery + contrast test)
Plan: tool/extract_pptx_theme.dart → design/tokens.json + app_colors.dart · Noto fonts bundled ·
AppTheme light/dark + SemanticColors (danger, caution, stage tints) · shared widgets (TintCard,
WarningSurface, footer, ReviewBadge, StatusPill, AppScaffold) · /gallery · contrast + danger-audit + golden.
No Android device yet: visual check done on golden render (test/widget/goldens/gallery_light.png).
- [x] done

## Phase 3 — Content pipeline (PDF → weeks JSON + shared blocks, warning signs, UIP config, validator)
Plan: tool/pdf_to_content.py (faithful copy, shared blocks verified identical across weeks) ·
warning_signs (PDF p.43 + SPEC drafts) · symptoms · UIP/ANC/BP/emergency config · vaccine labels ·
content_validator.dart (pure Dart) + tool/check_content.dart (release gate, --demo) · ContentCatalog loader.
Gaps flagged TODO(clinical): postnatal text, milestones, UIP windows/limits, helpline, PNC timings.
- [x] done

## Phase 4 — Encrypted DB + repositories + migration test
Plan: drift tables (SPEC §6 + app_settings) with LocalDate text converter · SQLCipher open with
Keystore key (DatabaseKeyManager, fails closed) · repositories per feature with audit log ·
schema dump drift_schemas/ + SchemaVerifier test · encryption test (wrong/no key fails) · CRUD tests.
- [x] done

## Phase 5 — Onboarding + consent + Home + week cards + warning signs (S1–S8)
Plan: bootstrap (keystore → SQLCipher DB → preloaded content) · router with onboarding redirect ·
6-step onboarding (language, privacy, consent, LMP/EDD validation, profile with 'why', history) ·
Home per slide 6 · week cards per PDF layout (41–42 clamp, S4 block) · warning signs (3 lists, call
108/contacts, S4, helpline) · settings (language, contacts) · demo seed Meera wk24 · widget + golden tests.
No device: visual check via goldens (home/week24/warning_signs).
- [x] done

## Phase 6 — ANC calendar + reminders engine + notifications
Plan: pure reminder_planner (quiet hours 21–07, cap ≤3/day incl. digest, critical channel, stable ids) ·
NotificationService (flutter_local_notifications, 3 channels, tz, payload deep links, fake for tests) ·
ReminderSync provider reschedules idempotently on any change · ANC calendar (config windows + editable
visits, mark done with advice) · Reminders screen (plan, custom, cap/quiet/wellness controls) ·
permission asked at first need · manifest boot receivers + desugaring · unit + widget tests.
- [x] done

## Phase 7 — Wellness logs + charts + BP prompts
- [ ] done

## Phase 8 — Birth transition + postnatal + child immunisation + growth + milestones
- [ ] done

## Phase 9 — Privacy centre (app lock, export, delete) + 3-year summary PDF
- [ ] done

## Phase 10 — Localisation kn/hi/ur + RTL goldens
- [ ] done

## Phase 11 — Hardening (a11y, performance, release config)
- [ ] done

## Final Release
- [ ] check_content, analyze, test, integration_test all pass
- [ ] release signing (keystore outside repo)
- [ ] flutter build apk --release --dart-define=DEMO_BUILD=true
- [ ] device run in airplane mode (full demo path)
- [ ] docs/CLINICAL_REVIEW.md lists every TODO(clinical)
