import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Authentication service encapsulating Firebase Auth operations for Brewora.
class AuthService {
  final FirebaseAuth _auth;

  AuthService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;

  /// Current authenticated user instance (if any).
  User? get currentUser => _auth.currentUser;

  /// Stream of authentication state changes.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Registers a new user with Email, Password, and Display Name.
  Future<User> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // Update user display name in Firebase Auth profile
        await user.updateDisplayName(name.trim());
        await user.reload();
        return _auth.currentUser ?? user;
      } else {
        throw Exception('User creation failed. Please try again.');
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(mapFirebaseAuthError(e));
    } catch (e) {
      debugPrint('Registration error: $e');
      throw Exception('An unexpected error occurred during signup.');
    }
  }

  /// Logs in an existing user with Email and Password.
  Future<User> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        return user;
      } else {
        throw Exception('Login failed. Please check your credentials.');
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(mapFirebaseAuthError(e));
    } catch (e) {
      debugPrint('Login error: $e');
      throw Exception('An unexpected error occurred during login.');
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      debugPrint('Sign out error: $e');
      throw Exception('Failed to sign out. Please try again.');
    }
  }

  static String mapFirebaseAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'The email address format is invalid.';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      case 'weak-password':
        return 'The password is too weak. Please use at least 6 characters.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password. Please try again.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed login attempts. Please try again later.';
      case 'network-request-failed':
        return 'Network connection failed. Check your internet connection.';
      case 'operation-not-allowed':
        return 'Email/Password sign-in is not enabled in Firebase Console.';
      default:
        return e.message ?? 'Authentication failed. Code: ${e.code}';
    }
  }
}
