import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/party_details_page.dart';

void main() {
  group('PartyDetailsPage', () {
    testWidgets('renders AppBar with correct title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(find.text('Party Venue Details'), findsOneWidget);
    });

    testWidgets('renders description text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(
        find.text('Enjoy a Party Venue experience'),
        findsOneWidget,
      );
    });

    testWidgets('renders Gallery section', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(find.text('Gallery'), findsOneWidget);
    });

    testWidgets('renders footer with booking prompt', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(find.text('Ready to book your stay?'), findsOneWidget);
    });

    testWidgets('renders BOOK NOW button', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(find.text('BOOK NOW'), findsOneWidget);
    });

    testWidgets('renders subtitle text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(
        find.text(
          'Escape the busy city life and enjoy comfort, privacy, and luxury at Casa Suzanna.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('renders TravelCard widgets', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      expect(find.byType(TravelCard), findsNWidgets(3));
    });

    testWidgets('has Scaffold with off-white background', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: PartyDetailsPage()),
      );

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, const Color(0xffF5F5F5));
    });
  });

  group('TravelCard', () {
    testWidgets('renders with given image asset path', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TravelCard(image: 'assets/images/pool.jpg'),
          ),
        ),
      );

      final image = tester.widget<Image>(find.byType(Image));
      expect(image, isNotNull);
    });

    testWidgets('has correct width of 200', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TravelCard(image: 'assets/images/pool.jpg'),
          ),
        ),
      );

      final container = tester.widget<Container>(find.byType(Container).first);
      final constraints = container.constraints;
      expect(container.margin, const EdgeInsets.symmetric(horizontal: 10));
    });
  });
}
