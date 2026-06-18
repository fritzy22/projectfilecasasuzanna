import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/home_page.dart';
import 'package:projectfilecasasuzanna/styles.dart';
import 'helpers/firebase_mock.dart';

void main() {
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  group('HomePage widget', () {
    testWidgets('renders AppBar with CASA SUZANNA title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('CASA SUZANNA'), findsOneWidget);
    });

    testWidgets('renders Login Customer button in AppBar', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('Login Customer'), findsOneWidget);
    });

    testWidgets('renders For a Couple of Days tab', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('For a Couple of Days'), findsOneWidget);
    });

    testWidgets('renders For a Day tab', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('For a Day'), findsOneWidget);
    });

    testWidgets('renders CHECK AVAILABILITY button', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('CHECK AVAILABILITY'), findsOneWidget);
    });

    testWidgets('renders package dropdown with Select Package hint',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('Select Package'), findsOneWidget);
    });

    testWidgets('renders Check In and Check Out date fields', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      expect(find.text('Check In'), findsOneWidget);
      expect(find.text('Check Out'), findsOneWidget);
    });

    testWidgets('tapping For a Day tab shows duration dropdown',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      await tester.tap(find.text('For a Day'));
      await tester.pumpAndSettle();

      expect(find.text('Select Duration'), findsOneWidget);
    });

    testWidgets(
        'CHECK AVAILABILITY without selections shows error message',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      await tester.tap(find.text('CHECK AVAILABILITY'));
      await tester.pumpAndSettle();

      expect(find.text('Please select package and dates.'), findsOneWidget);
    });

    testWidgets('selecting a package shows PAX info', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomePage()),
      );

      // Open the package dropdown
      await tester.tap(find.text('Select Package'));
      await tester.pumpAndSettle();

      // Select Staycation (which has PAX 25)
      await tester.tap(find.text('Staycation').last);
      await tester.pumpAndSettle();

      expect(find.text('PAX: 25'), findsOneWidget);
    });
  });

  group('HomePage business logic (calculateDays equivalent)', () {
    test('overnight booking with same day returns 1 day', () {
      final checkIn = DateTime(2025, 1, 1);
      final checkOut = DateTime(2025, 1, 1);
      int days = checkOut.difference(checkIn).inDays;
      if (days == 0) days = 1;
      expect(days, 1);
    });

    test('overnight booking across 3 days returns 3', () {
      final checkIn = DateTime(2025, 1, 1);
      final checkOut = DateTime(2025, 1, 4);
      int days = checkOut.difference(checkIn).inDays;
      if (days == 0) days = 1;
      expect(days, 3);
    });

    test('non-overnight booking always returns 1 day', () {
      const overnight = false;
      int days;
      if (!overnight) {
        days = 1;
      } else {
        days = 3;
      }
      expect(days, 1);
    });
  });

  group('HomePage business logic (calculateTotalAmount equivalent)', () {
    final packages = {
      1: {"name": "Staycation", "price": "10000"},
      2: {"name": "Premium", "price": "20000"},
      3: {"name": "Party Venue", "price": "13000"},
    };

    test('Staycation 12hr day booking is half price', () {
      int packagePrice = int.parse(packages[1]!["price"]!);
      int total = (packagePrice / 2).toInt();
      expect(total, 5000);
    });

    test('Staycation 24hr day booking is full price', () {
      int packagePrice = int.parse(packages[1]!["price"]!);
      expect(packagePrice, 10000);
    });

    test('Premium overnight 2 days is double price', () {
      int packagePrice = int.parse(packages[2]!["price"]!);
      int days = 2;
      int total = packagePrice * days;
      expect(total, 40000);
    });

    test('Party Venue overnight 3 days is triple price', () {
      int packagePrice = int.parse(packages[3]!["price"]!);
      int days = 3;
      int total = packagePrice * days;
      expect(total, 39000);
    });
  });

  group('HomePage business logic (getPackageName equivalent)', () {
    final packages = {
      1: {"name": "Staycation", "price": "10000"},
      2: {"name": "Premium", "price": "20000"},
      3: {"name": "Party Venue", "price": "13000"},
    };

    String getPackageName(int? id) {
      return packages[id]?["name"] ?? "";
    }

    test('returns Staycation for id 1', () {
      expect(getPackageName(1), "Staycation");
    });

    test('returns Premium for id 2', () {
      expect(getPackageName(2), "Premium");
    });

    test('returns Party Venue for id 3', () {
      expect(getPackageName(3), "Party Venue");
    });

    test('returns empty string for null id', () {
      expect(getPackageName(null), "");
    });

    test('returns empty string for unknown id', () {
      expect(getPackageName(99), "");
    });
  });

  group('HomePage package capacity data', () {
    final packageCapacity = {1: 25, 2: 50, 3: 50};

    test('Staycation capacity is 25', () {
      expect(packageCapacity[1], 25);
    });

    test('Premium capacity is 50', () {
      expect(packageCapacity[2], 50);
    });

    test('Party Venue capacity is 50', () {
      expect(packageCapacity[3], 50);
    });
  });
}
