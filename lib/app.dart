import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/menu/menu_screen.dart';
import 'services/auth_service.dart';

class BreworaApp extends StatelessWidget {
  final bool isFirebaseInitialized;
  final AuthService? authService;

  const BreworaApp({
    super.key,
    this.isFirebaseInitialized = true,
    this.authService,
  });

  @override
  Widget build(BuildContext context) {
    final activeAuthService = authService ?? AuthService();

    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: !isFirebaseInitialized
          ? const _FirebaseErrorScreen()
          : StreamBuilder<User?>(
              stream: activeAuthService.authStateChanges,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const _SplashScreen();
                }

                if (snapshot.hasData && snapshot.data != null) {
                  final user = snapshot.data!;
                  final displayName =
                      (user.displayName != null &&
                          user.displayName!.trim().isNotEmpty)
                      ? user.displayName!
                      : user.email?.split('@').first ?? 'Coffee Lover';

                  return MenuScreen(
                    userName: displayName,
                    userEmail: user.email ?? 'user@brewora.com',
                    authService: activeAuthService,
                  );
                }

                return LoginScreen(authService: activeAuthService);
              },
            ),
    );
  }
}

/// Startup splash screen during initial auth state resolution.
class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: const BoxDecoration(
                color: AppConstants.espresso,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.coffee_rounded,
                size: 50,
                color: AppConstants.cream,
              ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            const Text(
              AppConstants.appName,
              style: TextStyle(
                color: AppConstants.espresso,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.paddingLarge),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppConstants.caramel),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fallback screen when Firebase fails to initialize.
class _FirebaseErrorScreen extends StatelessWidget {
  const _FirebaseErrorScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                size: 60,
                color: AppConstants.errorRed,
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              const Text(
                'Firebase Configuration Required',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.espresso,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              const Text(
                'Please run `flutterfire configure` to connect your Firebase project.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppConstants.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
