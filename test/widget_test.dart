import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel23/main.dart';

void main() {
  testWidgets('Hotel23 app starts on landing screen', (tester) async {
    await tester.pumpWidget(const Hotel23App());

    expect(find.text('Hotel23'), findsOneWidget);
    expect(find.text('Find Best Hotels Around The World!'), findsOneWidget);
  });

  testWidgets('booking flow adds searched hotel to My Bookings',
      (tester) async {
    await tester.pumpWidget(const Hotel23App());

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'demo@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Greece');
    await tester.pump();
    await tester.tap(find.widgetWithText(ListTile, 'Santorini'));
    await tester.pumpAndSettle();

    expect(find.text('Santorini'), findsWidgets);
    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Pay Now'));
    await tester.tap(find.text('Pay Now'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Back to Home Page'));
    await tester.tap(find.text('Back to Home Page'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Bookings'));
    await tester.pumpAndSettle();

    expect(find.text('Santorini'), findsOneWidget);
    expect(find.textContaining('17 Sep 2026'), findsOneWidget);
  });

  testWidgets('short password blocks sign in', (tester) async {
    await tester.pumpWidget(const Hotel23App());

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'demo@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'abc');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(
        find.text('Password must be at least 4 characters.'), findsOneWidget);
    expect(find.text('Get Started'), findsNothing);
  });

  testWidgets('sign out back button returns to welcome screen', (tester) async {
    await tester.pumpWidget(const Hotel23App());

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Find Best Hotels Around The World!'), findsOneWidget);
    expect(find.text('Welcome Back'), findsNothing);
  });

  testWidgets('system back after sign out returns to welcome screen',
      (tester) async {
    await tester.pumpWidget(const Hotel23App());

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Find Best Hotels Around The World!'), findsOneWidget);
    expect(find.text('Welcome Back'), findsNothing);
  });

  testWidgets('phone sized auth onboarding and detail layouts fit',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const Hotel23App());

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(find.text("Don't have an Account? Sign Up"), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Already have an Account? Sign In'), findsOneWidget);

    await tester.tap(find.text('Already have an Account? Sign In'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Get Started'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Imperial Hotel Vung Tau'));
    await tester.tap(find.text('Imperial Hotel Vung Tau'));
    await tester.pumpAndSettle();
    expect(find.text('Book Now'), findsOneWidget);
  });
}
