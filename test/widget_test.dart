import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lvs_test/main.dart';
import 'package:lvs_test/core/services/auth_service.dart';
import 'package:lvs_test/core/providers/app_providers.dart';

class FakeAuthService implements AuthService {
  @override
  Stream<User?> get authStateChanges => Stream.value(null);

  @override
  User? get currentUser => null;

  @override
  Future<UserCredential?> signInWithGoogle() async => null;

  @override
  Future<void> signOut() async {}
}

void main() {
  testWidgets('App renders splash screen initially with logo', (
    WidgetTester tester,
  ) async {
    final authService = FakeAuthService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [authServiceProvider.overrideWithValue(authService)],
        child: const MyApp(),
      ),
    );

    expect(find.byType(Image), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2800));
    await tester.pump();
  });
}
