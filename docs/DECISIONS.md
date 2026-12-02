# DECISIONS (technical choices made without asking)

1. **SQLCipher via `package:sqlite3` 3.x hooks** — `sqlcipher_flutter_libs` is end-of-life (0.7.0+eol).
   Encryption is enabled with `hooks.user_defines.sqlite3.source: sqlcipher` in pubspec.yaml.
2. **`material_ui` package** — Flutter 3.50 deprecates `package:flutter/material.dart`; the app imports
   `package:material_ui/material_ui.dart` and wraps the tree with `MaterialUiCompatibilityBridge` for
   plugins that still use the legacy library.
3. **No Riverpod/freezed code generation** — hand-written providers (Riverpod 3 `Notifier`/`Provider`)
   and small immutable model classes. Fewer generated files, faster builds; Drift still uses build_runner.
4. **Fonts: Noto Sans instead of Aptos** — the deck uses Aptos (Microsoft licence, not redistributable).
   Noto Sans + Noto Sans Kannada/Devanagari + Noto Naskh Arabic (OFL) are bundled in assets/fonts.
5. **Accessible tones of deck colours** — deck teal `#1A9991` is 3.1–3.5:1 on the deck tints, below the
   4.5:1 body-text rule. `tool/extract_pptx_theme.dart` keeps the exact deck values *and* derives
   same-hue darker tones (`primaryAccessible` etc.) used for text and filled buttons. Exact teal is used
   for icons/indicators (≥3:1). Coral is decorative only (its accessible tone is too close to danger red).
6. **Danger colour** — the deck has no red; the spec fallback `#C62828` is used, only inside
   `WarningSurface` widgets (enforced by a widget-tree test). Form validation errors use dark amber.
7. **PDF converter in Python** — `tool/pdf_to_content.py` (PyMuPDF) is a one-off build-time tool; Dart has no
   maintained PDF text extractor. Its output JSON is committed; the app never reads the PDF.
8. **UIP schema: months as well as days** — doses due "at 9 months" use `dueAgeMonths`/`windowEndMonths`
   (calendar months via `LocalDate.addMonths`) instead of an approximate day count. Day fields still work.
9. **All content preloaded at start-up** (`ContentCatalog`) so warning signs render on the first frame.
10. **Trimester by displayed week** — SPEC 7.1 says "by PDF headings": displayed week 14 (GA 13w0d–13w6d) is
    2nd trimester, displayed week 28 (GA 27w0d–27w6d) is 3rd. This is one week earlier than the
    completed-weeks convention; flagged in CLINICAL_REVIEW.md for confirmation.
11. **"After 42w 0d"** is implemented as GA ≥ 294 days (the card shows from 42w 0d — the safer reading).
12. **Seizures** added to the pregnancy warning list from SPEC 8.2 / deck slide 12 (not on PDF p.43).
13. **No permission_handler** — `flutter_local_notifications` requests POST_NOTIFICATIONS itself; one fewer plugin.
14. **Inexact alarms only** — the spec's permission list excludes SCHEDULE_EXACT_ALARM, so the optional
    "exact time" mode is not offered; all reminders use `inexactAllowWhileIdle`.
15. **Daily cap = digest included** — with N > cap non-critical reminders on a day, (cap − 1) are sent
    individually and the rest merge into one digest, so the day never exceeds the cap.
16. **Reboot** — flutter_local_notifications re-registers scheduled alarms on BOOT_COMPLETED; the app also
    reschedules idempotently on every start (stable ids from FNV-1a hashes of reminder keys).
17. **UI follows the deck's app mock-ups, not the slide chrome** — colours were sampled from slides 2 and 19
    (rose #E73680, plum #4D1854, blush #FCF5FD). Text and button roses were darkened (#D81B60, #B0124F) for
    WCAG AA. The generated teal `AppColors` remain for danger/tertiary.
18. **Poppins bundled** (SIL OFL, `assets/fonts/OFL-Poppins.txt`) as the mock-up typeface; Noto families are
    fallbacks for Kannada, Devanagari and Urdu.
19. **Artwork comes from the deck itself** — `tool/extract_deck_art.py` crops the icons and illustrations from
    the pptx media. Nothing is generated or downloaded; no new packages.
20. **Bottom navigation** — five tabs in a `StatefulShellRoute.indexedStack`; Log is the centre action. Warning
    signs stay in every tab header (S2).
21. **Log screen prompts** use only `bp_thresholds.json` (SPEC 7.5). No "normal" wording and no water target,
    because neither is in the content assets.
