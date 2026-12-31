import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/auth/services/auth_service.dart';

void main() {
  final auth = AuthService.instance;

  setUp(() async {
    await auth.signOut();
  });

  test('successful login with demo credentials updates session', () async {
    final user = await auth.signInWithEmail(
      email: 'demo@furryadopt.app',
      password: 'password123',
    );
    expect(user.email, 'demo@furryadopt.app');
    expect(auth.isSignedIn, isTrue);
  });

  test('unsuccessful login with wrong password throws AuthException', () async {
    expect(
      () => auth.signInWithEmail(
        email: 'demo@furryadopt.app',
        password: 'wrongpassword',
      ),
      throwsA(isA<AuthException>()),
    );
    expect(auth.isSignedIn, isFalse);
  });

  test('unsuccessful login with unknown email throws AuthException', () async {
    expect(
      () => auth.signInWithEmail(
        email: 'unknown@furryadopt.app',
        password: 'password123',
      ),
      throwsA(isA<AuthException>()),
    );
    expect(auth.isSignedIn, isFalse);
  });

  test('logout clears active session', () async {
    await auth.signInWithEmail(
      email: 'demo@furryadopt.app',
      password: 'password123',
    );
    expect(auth.isSignedIn, isTrue);
    await auth.signOut();
    expect(auth.isSignedIn, isFalse);
  });
}
