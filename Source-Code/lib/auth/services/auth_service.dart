import '../../firebase/firebase_config.dart';

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}

class AuthResult {
  const AuthResult({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
  });

  final String uid;
  final String fullName;
  final String email;
  final String phoneNumber;
}

/// Authentication service abstraction ready for Firebase Authentication.
///
/// When `firebase_auth` is added to `pubspec.yaml` and `FirebaseConfig.isConfigured`
/// is set to `true` via `flutterfire configure`, swap the registration body with
/// `FirebaseAuth.instance.createUserWithEmailAndPassword(...)`.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final Map<String, String> _localUsers = {};

  Future<AuthResult> registerWithEmail({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();

    if (FirebaseConfig.isConfigured) {
      throw const AuthException(
        'Connect firebase_auth and run `flutterfire configure` to enable live Firebase Auth.',
      );
    }

    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (_localUsers.containsKey(normalizedEmail)) {
      throw const AuthException('An account with this email already exists.');
    }

    _localUsers[normalizedEmail] = password;

    return AuthResult(
      uid: 'local-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      email: normalizedEmail,
      phoneNumber: phoneNumber.trim(),
    );
  }
}
