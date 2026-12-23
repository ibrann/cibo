import 'package:cibo_semut_hitam/app.dart';
import 'package:cibo_semut_hitam/core/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Splash screen renders brand identity and coordinates',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CiboApp(initialRoute: AppRoutes.splash));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('CIBO & SEMUT HITAM'), findsOneWidget);
    expect(find.text('Gear Up. Tread Lightly.'), findsOneWidget);
    expect(
      find.text('6.9175° S · 107.6191° E · EXPEDITION OS'),
      findsOneWidget,
    );

    // Flush the splash auto-navigation timer cleanly.
    await tester.pump(const Duration(milliseconds: 2500));
  });

  testWidgets('Login screen validates and opens main expedition shell',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CiboApp(initialRoute: AppRoutes.login));
    await tester.pumpAndSettle();

    expect(find.text('Sign In to Basecamp'), findsOneWidget);
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Recommended Gear & Kits'), findsOneWidget);
    expect(find.text('Trending Basecamps'), findsOneWidget);
  });

  testWidgets('Main shell navigates across Gear Kit, Trips, and Chat tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CiboApp(initialRoute: AppRoutes.main));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gear Kit'));
    await tester.pumpAndSettle();
    expect(find.text('My Gear Kit'), findsOneWidget);

    await tester.tap(find.text('Trips'));
    await tester.pumpAndSettle();
    expect(find.text('Trip Planner'), findsOneWidget);

    await tester.tap(find.text('Chat'));
    await tester.pumpAndSettle();
    expect(find.text('CIBO Gear Specialist'), findsOneWidget);
    expect(find.byIcon(Icons.send_rounded), findsOneWidget);
  });
}
