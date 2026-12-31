import 'package:material_ui/material_ui.dart';

import '../firebase/firebase_config.dart';
import '../models/adoption_application.dart';

/// Adoption applications repository ready for Firebase Firestore
/// (`adoption_requests` collection).
class AdoptionService extends ChangeNotifier {
  AdoptionService._();
  static final AdoptionService instance = AdoptionService._();

  final List<AdoptionApplication> _applications = [
    AdoptionApplication(
      id: 'req-demo-1',
      userId: 'demo-user',
      applicantName: 'Demo Adopter',
      email: 'demo@furryadopt.app',
      phoneNumber: '9876543210',
      address: 'Coimbatore, Tamil Nadu',
      dogId: 'dog-1',
      dogName: 'Milo',
      dogBreed: 'Golden Retriever',
      livingEnvironment: 'House with Yard',
      previousPetExperience: 'Raised a Labrador for 6 years.',
      reasonForAdoption: 'Looking for a friendly companion for daily walks.',
      createdAt: DateTime(2026, 12, 30),
      status: 'Pending',
    ),
  ];

  List<AdoptionApplication> get applications => List<AdoptionApplication>.unmodifiable(_applications);

  Future<AdoptionApplication> submitApplication(AdoptionApplication application) async {
    if (FirebaseConfig.isConfigured) {
      // Write to Firestore: adoption_requests/{application.id}
    }
    await Future<void>.delayed(const Duration(milliseconds: 350));
    _applications.insert(0, application);
    notifyListeners();
    return application;
  }
}
