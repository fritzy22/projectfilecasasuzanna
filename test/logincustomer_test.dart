import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/logincustomer.dart';
import 'helpers/firebase_mock.dart';

void main() {
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  group('LoginCustomerPage widget', () {
    Widget buildTestWidget() {
      return MaterialApp(
        home: Navigator(
          onGenerateRoute: (settings) {
            return MaterialPageRoute(
              builder: (context) => const LoginCustomerPage(),
            );
          },
        ),
      );
    }

    void setLargeViewport(WidgetTester tester) {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;
    }

    void resetViewport(WidgetTester tester) {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    }

    testWidgets('renders Login title', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Login'), findsWidgets);
    });

    testWidgets('renders Email text field', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Email'), findsOneWidget);
    });

    testWidgets('renders Password text field', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('renders Remember me checkbox', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Remember me'), findsOneWidget);
      expect(find.byType(Checkbox), findsOneWidget);
    });

    testWidgets('renders Forgot Password button', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Forgot Password?'), findsOneWidget);
    });

    testWidgets('renders back button', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    });

    testWidgets('password field is initially obscured', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.byIcon(Icons.visibility_off), findsOneWidget);
    });

    testWidgets('tapping visibility icon toggles password visibility',
        (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.byIcon(Icons.visibility_off), findsOneWidget);

      await tester.tap(find.byIcon(Icons.visibility_off));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.visibility), findsOneWidget);
    });

    testWidgets('checkbox toggles remember me state', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
      expect(checkbox.value, isFalse);

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      final updatedCheckbox = tester.widget<Checkbox>(find.byType(Checkbox));
      expect(updatedCheckbox.value, isTrue);
    });

    testWidgets('login with empty fields shows error message',
        (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      final loginButtons = find.widgetWithText(ElevatedButton, 'Login');
      await tester.tap(loginButtons);
      await tester.pumpAndSettle();

      expect(
        find.text('Please enter email and password.'),
        findsOneWidget,
      );
    });

    testWidgets('login with only email shows error message', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      await tester.enterText(
        find.widgetWithText(TextField, 'Email'),
        'test@example.com',
      );

      final loginButtons = find.widgetWithText(ElevatedButton, 'Login');
      await tester.tap(loginButtons);
      await tester.pumpAndSettle();

      expect(
        find.text('Please enter email and password.'),
        findsOneWidget,
      );
    });

    testWidgets('renders email and lock icons', (tester) async {
      setLargeViewport(tester);
      addTearDown(() => resetViewport(tester));

      final oldHandler = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.toString().contains('overflowed')) return;
        oldHandler?.call(details);
      };
      addTearDown(() => FlutterError.onError = oldHandler);

      await tester.pumpWidget(buildTestWidget());

      expect(find.byIcon(Icons.email_outlined), findsOneWidget);
      expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    });
  });
}
