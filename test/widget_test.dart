import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopmate/main.dart';
import 'package:shopmate/src/features/auth/providers/auth_provider.dart';

void main() {
  testWidgets('App renders main scaffold without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Override authStateProvider to simulate a logged-out state for testing
          authStateProvider.overrideWithValue(null),
        ],
        child: const ShopMateApp(),
      ),
    );

    // Initial render
    await tester.pump();

    // Verify that the MaterialApp is found
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
