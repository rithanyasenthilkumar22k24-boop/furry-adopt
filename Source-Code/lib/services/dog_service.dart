import 'package:material_ui/material_ui.dart';

import '../firebase/firebase_config.dart';
import '../models/dog.dart';

/// Dog listings repository ready for Firebase Firestore (`dogs` collection).
class DogService extends ChangeNotifier {
  DogService._();
  static final DogService instance = DogService._();

  final List<Dog> _localDogs = List<Dog>.of(sampleDogs);

  List<Dog> get dogs => List<Dog>.unmodifiable(_localDogs);

  Future<List<Dog>> fetchDogs() async {
    if (FirebaseConfig.isConfigured) {
      // Replace with FirebaseFirestore.instance.collection('dogs').get()
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List<Dog>.unmodifiable(_localDogs);
  }

  void addDog(Dog dog) {
    _localDogs.insert(0, dog);
    notifyListeners();
  }

  void updateDog(Dog updated) {
    final idx = _localDogs.indexWhere((d) => d.id == updated.id);
    if (idx == -1) return;
    _localDogs[idx] = updated;
    notifyListeners();
  }

  void removeDog(String id) {
    _localDogs.removeWhere((d) => d.id == id);
    notifyListeners();
  }

  void toggleAvailability(String id) {
    final idx = _localDogs.indexWhere((d) => d.id == id);
    if (idx == -1) return;
    final dog = _localDogs[idx];
    _localDogs[idx] = dog.copyWith(isAvailable: !dog.isAvailable);
    notifyListeners();
  }
}
