import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase yapılandırma seçenekleri.
///
/// Android için google-services.json dosyasını Firebase Console'dan indirip
/// android/app/ klasörüne yerleştirin.
///
/// iOS için GoogleService-Info.plist dosyasını Firebase Console'dan indirip
/// ios/Runner/ klasörüne yerleştirin.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Web platformu için Firebase yapılandırması tanımlanmamış.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'Bu platform için Firebase yapılandırması tanımlanmamış: $defaultTargetPlatform',
        );
    }
  }

  // Android Firebase yapılandırması
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC3ElD6kwThnXCblt7_M8vxb0pm5KQq3L4',
    appId: '1:878610670727:android:17cbd836a5fded65b58422',
    messagingSenderId: '878610670727',
    projectId: 'ptrainer-cd34f',
    storageBucket: 'ptrainer-cd34f.firebasestorage.app',
  );

  // iOS Firebase yapılandırması
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCUUZ11jVred09UJ-hArEaDx3lzUDujZSE',
    appId: '1:878610670727:ios:1d328d184e766cdbb58422',
    messagingSenderId: '878610670727',
    projectId: 'ptrainer-cd34f',
    storageBucket: 'ptrainer-cd34f.firebasestorage.app',
    iosClientId:
        '878610670727-2r6dgjq97gcn06jpudvquk07j8o7burl.apps.googleusercontent.com',
    iosBundleId: 'com.edHelper.progressTracker',
  );
}
