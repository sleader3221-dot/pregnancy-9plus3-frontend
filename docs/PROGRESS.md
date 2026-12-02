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
- [ ] done

## Phase 4 — Encrypted DB + repositories + migration test
- [ ] done

## Phase 5 — Onboarding + consent + Home + week cards + warning signs (S1–S8)
- [ ] done

## Phase 6 — ANC calendar + reminders engine + notifications
- [ ] done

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
