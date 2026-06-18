import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:projectfilecasasuzanna/main.dart';
import 'helpers/firebase_mock.dart';

void main() {
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  testWidgets('CasaSuzannaApp renders MaterialApp', (WidgetTester tester) async {
    await tester.pumpWidget(const CasaSuzannaApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('CasaSuzannaApp renders HomePage with CASA SUZANNA title',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CasaSuzannaApp());

    expect(find.text('CASA SUZANNA'), findsOneWidget);
  });

  testWidgets('CasaSuzannaApp has correct theme', (WidgetTester tester) async {
    await tester.pumpWidget(const CasaSuzannaApp());

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.debugShowCheckedModeBanner, isFalse);
    expect(materialApp.title, 'Casa Suzanna');
  });
}
