import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/staycation_details_page.dart';

void main() {
  group('StaycationDetailsPage', () {
    testWidgets('renders AppBar with correct title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(find.text('Staycation Details'), findsOneWidget);
    });

    testWidgets('renders description text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(
        find.text('Enjoy a relaxing staycation experience'),
        findsOneWidget,
      );
    });

    testWidgets('renders Gallery section', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(find.text('Gallery'), findsOneWidget);
    });

    testWidgets('renders footer with booking prompt', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(find.text('Ready to book your stay?'), findsOneWidget);
    });

    testWidgets('renders BOOK NOW button', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(find.text('BOOK NOW'), findsOneWidget);
    });

    testWidgets('renders subtitle about comfort and luxury', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(
        find.text(
          'Escape the busy city life and enjoy comfort, privacy, and luxury at Casa Suzanna.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('renders TravelCard widgets for gallery', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      expect(find.byType(TravelCard), findsNWidgets(3));
    });

    testWidgets('has Scaffold with off-white background', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, const Color(0xffF5F5F5));
    });

    testWidgets('AppBar has black background', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: StaycationDetailsPage()),
      );

      final appBar = tester.widget<AppBar>(find.byType(AppBar));
      expect(appBar.backgroundColor, Colors.black);
    });
  });
}
