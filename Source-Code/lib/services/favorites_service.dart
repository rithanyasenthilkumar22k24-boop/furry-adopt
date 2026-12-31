import 'package:material_ui/material_ui.dart';

import '../auth/services/auth_service.dart';
import '../firebase/firebase_config.dart';

/// Per-user favorites repository ready for Firebase Firestore synchronization
/// (`users/{uid}/favorites/{dogId}`).
///
/// Using a [ChangeNotifier] ensures Android and Web UI stay immediately in sync
/// when favorites are added or removed.
class FavoritesService extends ChangeNotifier {
  FavoritesService._();
  static final FavoritesService instance = FavoritesService._();

  final Map<String, Set<String>> _favoritesByUser = {};

  String get _activeUid => AuthService.instance.currentUser?.uid ?? 'guest';

  Set<String> get activeFavorites =>
      Set<String>.unmodifiable(_favoritesByUser[_activeUid] ?? <String>{});

  bool isFavorite(String dogId) =>
      _favoritesByUser[_activeUid]?.contains(dogId) ?? false;

  Future<void> toggleFavorite(String dogId) async {
    final uid = _activeUid;
    final set = _favoritesByUser.putIfAbsent(uid, () => <String>{});

    if (set.contains(dogId)) {
      set.remove(dogId);
      if (FirebaseConfig.isConfigured) {
        // Delete from Firestore: users/{uid}/favorites/{dogId}
      }
    } else {
      set.add(dogId);
      if (FirebaseConfig.isConfigured) {
        // Write to Firestore: users/{uid}/favorites/{dogId}
      }
    }
    notifyListeners();
  }
}
