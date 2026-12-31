import 'firebase_config.dart';

/// Collection names matching Cloud Firestore structure.
abstract final class FirestoreCollections {
  static const users = 'users';
  static const dogs = 'dogs';
  static const favorites = 'favorites';
  static const adoptionRequests = 'adoption-requests';
  static const notifications = 'notifications';
}

/// Generic Firestore-ready CRUD database service with unique document IDs
/// and automatic `createdAt` / `updatedAt` timestamps.
class FirestoreDatabaseService {
  FirestoreDatabaseService._();
  static final FirestoreDatabaseService instance = FirestoreDatabaseService._();

  int _docSeq = 1;
  final Map<String, Map<String, Map<String, dynamic>>> _store = {
    FirestoreCollections.users: {},
    FirestoreCollections.dogs: {},
    FirestoreCollections.favorites: {},
    FirestoreCollections.adoptionRequests: {},
    FirestoreCollections.notifications: {},
  };

  String generateDocId(String collection) {
    return '$collection-${DateTime.now().microsecondsSinceEpoch}-${_docSeq++}';
  }

  Future<String> create(
    String collection,
    Map<String, dynamic> data, {
    String? docId,
  }) async {
    final id = docId ?? generateDocId(collection);
    final now = DateTime.now().toIso8601String();
    final record = <String, dynamic>{
      ...data,
      'id': id,
      'createdAt': data['createdAt'] ?? now,
      'updatedAt': now,
    };

    if (FirebaseConfig.isConfigured) {
      // Delegate to FirebaseFirestore.instance.collection(collection).doc(id).set(record)
    }
    _store.putIfAbsent(collection, () => {})[id] = record;
    return id;
  }

  Future<Map<String, dynamic>?> read(String collection, String docId) async {
    return _store[collection]?[docId];
  }

  Future<List<Map<String, dynamic>>> list(String collection) async {
    return (_store[collection]?.values ?? const []).toList();
  }

  Future<void> update(
    String collection,
    String docId,
    Map<String, dynamic> patch,
  ) async {
    final bucket = _store.putIfAbsent(collection, () => {});
    final existing = bucket[docId] ?? {'id': docId};
    bucket[docId] = {
      ...existing,
      ...patch,
      'updatedAt': DateTime.now().toIso8601String(),
    };
  }

  Future<void> delete(String collection, String docId) async {
    _store[collection]?.remove(docId);
  }
}
