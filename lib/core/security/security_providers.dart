import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'key_store.dart';

/// Overridden at start-up with the keystore-backed store.
final secretStoreProvider = Provider<SecretStore>((ref) => MemorySecretStore());
