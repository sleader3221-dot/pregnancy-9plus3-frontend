# DECISIONS (technical choices made without asking)

1. **SQLCipher via `package:sqlite3` 3.x hooks** — `sqlcipher_flutter_libs` is end-of-life (0.7.0+eol).
   Encryption is enabled with `hooks.user_defines.sqlite3.source: sqlcipher` in pubspec.yaml.
2. **`material_ui` package** — Flutter 3.50 deprecates `package:flutter/material.dart`; the app imports
   `package:material_ui/material_ui.dart` and wraps the tree with `MaterialUiCompatibilityBridge` for
   plugins that still use the legacy library.
3. **No Riverpod/freezed code generation** — hand-written providers (Riverpod 3 `Notifier`/`Provider`)
   and small immutable model classes. Fewer generated files, faster builds; Drift still uses build_runner.
