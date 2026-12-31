import 'package:material_ui/material_ui.dart';

import '../firebase/firebase_config.dart';
import '../models/adoption_application.dart';

class DuplicateRequestException implements Exception {
  const DuplicateRequestException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Adoption applications repository ready for Firebase Firestore
/// (`adoption_requests` collection).
class AdoptionService extends ChangeNotifier {
  AdoptionService._();
  static final AdoptionService instance = AdoptionService._();

  int _sequence = 1001;

  final List<AdoptionApplication> _applications = [
    AdoptionApplication(
      id: 'FA-2026-1000',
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

  List<AdoptionApplication> get applications =>
      List<AdoptionApplication>.unmodifiable(_applications);

  String generateRequestId() {
    final year = DateTime.now().year;
    final id = 'FA-$year-${_sequence++}';
    return id;
  }

  bool hasActiveRequest({required String userId, required String dogId}) {
    return _applications.any(
      (req) =>
          req.userId == userId &&
          req.dogId == dogId &&
          (req.status == 'Pending' || req.status == 'Approved'),
    );
  }

  Future<AdoptionApplication> submitApplication(AdoptionApplication application) async {
    if (hasActiveRequest(userId: application.userId, dogId: application.dogId)) {
      throw DuplicateRequestException(
        'You already have an active adoption request for ${application.dogName}.',
      );
    }

    final saved = AdoptionApplication(
      id: application.id.startsWith('FA-') ? application.id : generateRequestId(),
      userId: application.userId,
      applicantName: application.applicantName,
      email: application.email,
      phoneNumber: application.phoneNumber,
      address: application.address,
      dogId: application.dogId,
      dogName: application.dogName,
      dogBreed: application.dogBreed,
      livingEnvironment: application.livingEnvironment,
      previousPetExperience: application.previousPetExperience,
      reasonForAdoption: application.reasonForAdoption,
      createdAt: application.createdAt,
      status: 'Pending',
    );

    if (FirebaseConfig.isConfigured) {
      // Write to Firestore: adoption_requests/{saved.id}
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));
    _applications.insert(0, saved);
    notifyListeners();
    return saved;
  }

  void updateStatus(String requestId, String newStatus) {
    if (!const {'Pending', 'Approved', 'Rejected'}.contains(newStatus)) return;
    final idx = _applications.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final existing = _applications[idx];
    _applications[idx] = AdoptionApplication(
      id: existing.id,
      userId: existing.userId,
      applicantName: existing.applicantName,
      email: existing.email,
      phoneNumber: existing.phoneNumber,
      address: existing.address,
      dogId: existing.dogId,
      dogName: existing.dogName,
      dogBreed: existing.dogBreed,
      livingEnvironment: existing.livingEnvironment,
      previousPetExperience: existing.previousPetExperience,
      reasonForAdoption: existing.reasonForAdoption,
      createdAt: existing.createdAt,
      status: newStatus,
    );
    notifyListeners();
  }
}
