import '../firebase/firebase_config.dart';
import '../models/user_profile.dart';

/// User profile repository ready for Firebase Firestore (`users/{uid}`).
///
/// When `cloud_firestore` is configured and `FirebaseConfig.isConfigured` is
/// `true`, delegate `getProfile` and `saveProfile` to
/// `FirebaseFirestore.instance.collection('users').doc(uid)`.
class UserProfileService {
  UserProfileService._();
  static final UserProfileService instance = UserProfileService._();

  final Map<String, UserProfile> _cache = {};

  UserProfile getProfile({
    required String uid,
    String fallbackName = 'Guest Adopter',
    String fallbackEmail = '',
    String fallbackPhone = '',
  }) {
    return _cache[uid] ??
        UserProfile(
          uid: uid,
          fullName: fallbackName,
          email: fallbackEmail,
          phoneNumber: fallbackPhone,
          address: '',
        );
  }

  Future<UserProfile> saveProfile(UserProfile profile) async {
    if (FirebaseConfig.isConfigured) {
      // Replace with FirebaseFirestore.instance.collection('users').doc(profile.uid).set(profile.toMap())
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _cache[profile.uid] = profile;
    return profile;
  }
}
