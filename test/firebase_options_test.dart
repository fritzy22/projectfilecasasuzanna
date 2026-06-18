import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projectfilecasasuzanna/firebase_options.dart';

void main() {
  group('DefaultFirebaseOptions', () {
    group('web options', () {
      test('has correct apiKey', () {
        expect(
          DefaultFirebaseOptions.web.apiKey,
          'AIzaSyDYlFa7IUsxAperMhQ2KEJ6pGMcE4-7TYk',
        );
      });

      test('has correct appId', () {
        expect(
          DefaultFirebaseOptions.web.appId,
          '1:447833641879:web:0239e18b4c8f10a23dead2',
        );
      });

      test('has correct messagingSenderId', () {
        expect(
          DefaultFirebaseOptions.web.messagingSenderId,
          '447833641879',
        );
      });

      test('has correct projectId', () {
        expect(
          DefaultFirebaseOptions.web.projectId,
          'projectfilecasasuzanna',
        );
      });

      test('has correct authDomain', () {
        expect(
          DefaultFirebaseOptions.web.authDomain,
          'projectfilecasasuzanna.firebaseapp.com',
        );
      });

      test('has correct storageBucket', () {
        expect(
          DefaultFirebaseOptions.web.storageBucket,
          'projectfilecasasuzanna.firebasestorage.app',
        );
      });

      test('has correct measurementId', () {
        expect(
          DefaultFirebaseOptions.web.measurementId,
          'G-EG8G3CFSV4',
        );
      });
    });

    group('android options', () {
      test('has correct apiKey', () {
        expect(
          DefaultFirebaseOptions.android.apiKey,
          'AIzaSyCBT9rWyM6OiF__JZKVjWqUjVecW_4RVUg',
        );
      });

      test('has correct appId', () {
        expect(
          DefaultFirebaseOptions.android.appId,
          '1:447833641879:android:3b9b1f24928d1b403dead2',
        );
      });

      test('has correct projectId', () {
        expect(
          DefaultFirebaseOptions.android.projectId,
          'projectfilecasasuzanna',
        );
      });
    });

    group('ios options', () {
      test('has correct apiKey', () {
        expect(
          DefaultFirebaseOptions.ios.apiKey,
          'AIzaSyAXHd7rm29B2AB8EJsVPKncPJooC_qTWmM',
        );
      });

      test('has correct appId', () {
        expect(
          DefaultFirebaseOptions.ios.appId,
          '1:447833641879:ios:796e7b9dd91e7bf03dead2',
        );
      });

      test('has correct iosBundleId', () {
        expect(
          DefaultFirebaseOptions.ios.iosBundleId,
          'com.example.projectfilecasasuzanna',
        );
      });
    });

    group('currentPlatform selection', () {
      test('returns android options in default test environment', () {
        // Flutter test environment defaults to TargetPlatform.android
        final options = DefaultFirebaseOptions.currentPlatform;
        expect(options.apiKey, DefaultFirebaseOptions.android.apiKey);
        expect(options.appId, DefaultFirebaseOptions.android.appId);
        expect(options.projectId, DefaultFirebaseOptions.android.projectId);
      });

      test('all platform options share same projectId', () {
        expect(DefaultFirebaseOptions.web.projectId, 'projectfilecasasuzanna');
        expect(
            DefaultFirebaseOptions.android.projectId, 'projectfilecasasuzanna');
        expect(DefaultFirebaseOptions.ios.projectId, 'projectfilecasasuzanna');
      });

      test('all platform options share same messagingSenderId', () {
        expect(DefaultFirebaseOptions.web.messagingSenderId, '447833641879');
        expect(
            DefaultFirebaseOptions.android.messagingSenderId, '447833641879');
        expect(DefaultFirebaseOptions.ios.messagingSenderId, '447833641879');
      });
    });
  });
}
