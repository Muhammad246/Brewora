import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'firebase_options.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool firebaseInitialized = false;

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseInitialized = true;

    // Initialize Firebase Cloud Messaging & Local Notifications
    await NotificationService().initialize();
  } catch (e) {
    debugPrint('Firebase initialization warning/error: $e');
  }

  runApp(BreworaApp(isFirebaseInitialized: firebaseInitialized));
}
