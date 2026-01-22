import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

import 'core/utils/env.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static FirebaseOptions get web => FirebaseOptions(
    apiKey: Env.getRequired('FIREBASE_WEB_API_KEY'),
    appId: Env.getRequired('FIREBASE_WEB_APP_ID'),
    messagingSenderId: Env.getRequired('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: Env.getRequired('FIREBASE_PROJECT_ID'),
    authDomain: Env.getRequired('FIREBASE_WEB_AUTH_DOMAIN'),
    databaseURL: Env.getRequired('FIREBASE_DATABASE_URL'),
    storageBucket: Env.getRequired('FIREBASE_STORAGE_BUCKET'),
    measurementId: Env.getRequired('FIREBASE_WEB_MEASUREMENT_ID'),
  );

  static FirebaseOptions get android => FirebaseOptions(
    apiKey: Env.getRequired('FIREBASE_ANDROID_API_KEY'),
    appId: Env.getRequired('FIREBASE_ANDROID_APP_ID'),
    messagingSenderId: Env.getRequired('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: Env.getRequired('FIREBASE_PROJECT_ID'),
    databaseURL: Env.getRequired('FIREBASE_DATABASE_URL'),
    storageBucket: Env.getRequired('FIREBASE_STORAGE_BUCKET'),
  );

  static FirebaseOptions get ios => FirebaseOptions(
    apiKey: Env.getRequired('FIREBASE_IOS_API_KEY'),
    appId: Env.getRequired('FIREBASE_IOS_APP_ID'),
    messagingSenderId: Env.getRequired('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: Env.getRequired('FIREBASE_PROJECT_ID'),
    databaseURL: Env.getRequired('FIREBASE_DATABASE_URL'),
    storageBucket: Env.getRequired('FIREBASE_STORAGE_BUCKET'),
    iosBundleId: Env.getRequired('FIREBASE_IOS_BUNDLE_ID'),
  );

  static FirebaseOptions get macos => FirebaseOptions(
    apiKey: Env.getRequired('FIREBASE_MACOS_API_KEY'),
    appId: Env.getRequired('FIREBASE_MACOS_APP_ID'),
    messagingSenderId: Env.getRequired('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: Env.getRequired('FIREBASE_PROJECT_ID'),
    databaseURL: Env.getRequired('FIREBASE_DATABASE_URL'),
    storageBucket: Env.getRequired('FIREBASE_STORAGE_BUCKET'),
    iosBundleId: Env.getRequired('FIREBASE_MACOS_BUNDLE_ID'),
  );
}
