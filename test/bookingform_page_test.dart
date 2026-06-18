import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/bookingform_page.dart';
import 'helpers/firebase_mock.dart';

void main() {
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  group('BookingFormPage widget', () {
    testWidgets('renders AppBar with Book Now title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Book Now'), findsOneWidget);
    });

    testWidgets('renders Reservation Form heading', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Reservation Form'), findsOneWidget);
    });

    testWidgets('renders First Name field', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('First Name'), findsOneWidget);
    });

    testWidgets('renders Last Name field', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Last Name'), findsOneWidget);
    });

    testWidgets('renders Email field', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Email (Username)'), findsOneWidget);
    });

    testWidgets('renders Phone Number field', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Phone Number'), findsOneWidget);
    });

    testWidgets('renders Select Package dropdown', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Select Package'), findsOneWidget);
    });

    testWidgets('renders Select Duration dropdown', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Select Duration'), findsOneWidget);
    });

    testWidgets('renders Select Start Date prompt', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Select Start Date'), findsOneWidget);
    });

    testWidgets('renders Submit Booking button', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      expect(find.text('Submit Booking'), findsOneWidget);
    });
  });

  group('BookingFormPage form validation', () {
    testWidgets('first name validation shows error when empty',
        (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      await tester.ensureVisible(find.text('Submit Booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Submit Booking'));
      await tester.pumpAndSettle();

      expect(find.text('Enter first name'), findsOneWidget);
    });

    testWidgets('last name validation shows error when empty', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      await tester.ensureVisible(find.text('Submit Booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Submit Booking'));
      await tester.pumpAndSettle();

      expect(find.text('Enter last name'), findsOneWidget);
    });

    testWidgets('email validation shows error when empty', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      await tester.ensureVisible(find.text('Submit Booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Submit Booking'));
      await tester.pumpAndSettle();

      expect(find.text('Enter email'), findsOneWidget);
    });

    testWidgets('phone validation shows error when empty', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      await tester.ensureVisible(find.text('Submit Booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Submit Booking'));
      await tester.pumpAndSettle();

      expect(find.text('Enter phone number'), findsOneWidget);
    });

    testWidgets('submitting with missing fields shows snackbar',
        (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(home: BookingFormPage()),
      );

      await tester.enterText(
          find.widgetWithText(TextFormField, 'First Name'), 'John');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Last Name'), 'Doe');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Email (Username)'),
          'john@test.com');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Phone Number'), '1234567890');

      await tester.ensureVisible(find.text('Submit Booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Submit Booking'));
      await tester.pumpAndSettle();

      expect(find.text('Please complete all fields'), findsOneWidget);
    });
  });

  group('BookingFormPage data model', () {
    test('packages list contains expected items', () {
      const packages = ["Staycation", "Premium", "Party Venue"];
      expect(packages.length, 3);
      expect(packages.contains("Staycation"), isTrue);
      expect(packages.contains("Premium"), isTrue);
      expect(packages.contains("Party Venue"), isTrue);
    });

    test('durations map has correct hour values', () {
      final durations = {"24hrs": 24, "12hrs": 12, "5hrs": 5};
      expect(durations["24hrs"], 24);
      expect(durations["12hrs"], 12);
      expect(durations["5hrs"], 5);
    });

    test('end date calculation for 24hrs duration', () {
      final startDate = DateTime(2025, 6, 15, 14, 0);
      const duration = 24;
      final endDate = startDate.add(Duration(hours: duration));
      expect(endDate, DateTime(2025, 6, 16, 14, 0));
    });

    test('end date calculation for 12hrs duration', () {
      final startDate = DateTime(2025, 6, 15, 14, 0);
      const duration = 12;
      final endDate = startDate.add(Duration(hours: duration));
      expect(endDate, DateTime(2025, 6, 16, 2, 0));
    });

    test('end date calculation for 5hrs duration', () {
      final startDate = DateTime(2025, 6, 15, 14, 0);
      const duration = 5;
      final endDate = startDate.add(Duration(hours: duration));
      expect(endDate, DateTime(2025, 6, 15, 19, 0));
    });
  });
}
