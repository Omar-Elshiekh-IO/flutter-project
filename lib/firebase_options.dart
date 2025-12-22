import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBllGNypo9JE5ApyNsOb12Ua7q1v0xigm4',
    appId: '1:385448030962:web:YOUR_WEB_APP_ID',
    messagingSenderId: '385448030962',
    projectId: 'bookingapp-80995',
    authDomain: 'bookingapp-80995.firebaseapp.com',
    storageBucket: 'bookingapp-80995.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBllGNypo9JE5ApyNsOb12Ua7q1v0xigm4',
    appId: '1:385448030962:android:cd8744659c384eac26966b',
    messagingSenderId: '385448030962',
    projectId: 'bookingapp-80995',
    storageBucket: 'bookingapp-80995.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD23EfT6tyM1z13X5-Z-tN7c_EEU4mRmM8',
    appId: '1:385448030962:ios:c6ad28582edf085b26966b',
    messagingSenderId: '385448030962',
    projectId: 'bookingapp-80995',
    storageBucket: 'bookingapp-80995.firebasestorage.app',
    iosBundleId: 'com.example.flutterProject',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyD23EfT6tyM1z13X5-Z-tN7c_EEU4mRmM8',
    appId: '1:385448030962:ios:c6ad28582edf085b26966b',
    messagingSenderId: '385448030962',
    projectId: 'bookingapp-80995',
    storageBucket: 'bookingapp-80995.firebasestorage.app',
    iosBundleId: 'com.example.flutterProject',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBllGNypo9JE5ApyNsOb12Ua7q1v0xigm4',
    appId: '1:385448030962:android:cd8744659c384eac26966b',
    messagingSenderId: '385448030962',
    projectId: 'bookingapp-80995',
    storageBucket: 'bookingapp-80995.firebasestorage.app',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyBllGNypo9JE5ApyNsOb12Ua7q1v0xigm4',
    appId: '1:385448030962:android:cd8744659c384eac26966b',
    messagingSenderId: '385448030962',
    projectId: 'bookingapp-80995',
    storageBucket: 'bookingapp-80995.firebasestorage.app',
  );
}
