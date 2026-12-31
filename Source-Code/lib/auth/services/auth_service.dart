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

class _StoredAccount {
  const _StoredAccount({required this.result, required this.password});
  final AuthResult result;
  final String password;
}

/// Authentication & session service ready for Firebase Authentication.
///
/// When `firebase_auth` is added and `FirebaseConfig.isConfigured` is set to
/// `true` via `flutterfire configure`, delegate these methods to
/// `FirebaseAuth.instance`.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final Map<String, _StoredAccount> _localUsers = {
    'demo@furryadopt.app': const _StoredAccount(
      result: AuthResult(
        uid: 'demo-user',
        fullName: 'Demo Adopter',
        email: 'demo@furryadopt.app',
        phoneNumber: '9876543210',
      ),
      password: 'password123',
    ),
  };

  AuthResult? _currentUser;

  AuthResult? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;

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

    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (_localUsers.containsKey(normalizedEmail)) {
      throw const AuthException('An account with this email already exists.');
    }

    final result = AuthResult(
      uid: 'local-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      email: normalizedEmail,
      phoneNumber: phoneNumber.trim(),
    );

    _localUsers[normalizedEmail] = _StoredAccount(result: result, password: password);
    _currentUser = result;
    return result;
  }

  Future<AuthResult> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();

    if (FirebaseConfig.isConfigured) {
      throw const AuthException(
        'Connect firebase_auth and run `flutterfire configure` to enable live Firebase Auth.',
      );
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));

    final account = _localUsers[normalizedEmail];
    if (account == null) {
      throw const AuthException('No account found for this email address.');
    }
    if (account.password != password) {
      throw const AuthException('Incorrect password. Please try again.');
    }

    _currentUser = account.result;
    return account.result;
  }

  Future<void> sendPasswordResetEmail(String email) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (!normalizedEmail.contains('@')) {
      throw const AuthException('Enter a valid email address.');
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }

  Future<void> signOut() async {
    _currentUser = null;
  }
}
