import '../firebase/firebase_config.dart';
import '../models/dog.dart';

/// Dog listings repository ready for Firebase Firestore (`dogs` collection).
class DogService {
  DogService._();
  static final DogService instance = DogService._();

  final List<Dog> _localDogs = List<Dog>.of(sampleDogs);

  Future<List<Dog>> fetchDogs() async {
    if (FirebaseConfig.isConfigured) {
      // Replace with FirebaseFirestore.instance.collection('dogs').get()
    }
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return List<Dog>.unmodifiable(_localDogs);
  }
}
