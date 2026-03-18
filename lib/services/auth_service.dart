import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // Current user stream
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Current user
  User? get currentUser => _firebaseAuth.currentUser;

  // Initialize Google Sign In - call this before using any sign in methods
  Future<void> initializeGoogleSignIn() async {
    await _googleSignIn.initialize();
  }

  // Google Sign In
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a new credential using the idToken
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      return await _firebaseAuth.signInWithCredential(credential);
    } on GoogleSignInException catch (e) {
      // Log details for debugging
      try {
        // ignore: avoid_print
        debugPrint(
          'GoogleSignInException: code=${e.code} description=${e.description}',
        );
      } catch (_) {}
      if (e.code == GoogleSignInExceptionCode.canceled) {
        // User cancelled the sign-in
        return null;
      }
      throw Exception('Google ile giris yapilamadi: ${e.description}');
    } on FirebaseAuthException catch (e) {
      try {
        // ignore: avoid_print
        debugPrint(
          'FirebaseAuthException: code=${e.code} message=${e.message}',
        );
      } catch (_) {}
      throw _handleAuthException(e);
    } catch (e, st) {
      try {
        // ignore: avoid_print
        debugPrint('Unknown exception during Google sign-in: $e');
        // ignore: avoid_print
        debugPrint('$st');
      } catch (_) {}
      throw Exception('Google ile giris yapilamadi: $e');
    }
  }

  // Sign Out
  Future<void> signOut() async {
    await Future.wait([_firebaseAuth.signOut(), _googleSignIn.signOut()]);
  }

  // Handle Firebase Auth Exceptions
  Exception _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'account-exists-with-different-credential':
        return Exception(
          'Bu e-posta adresi baska bir giris yontemiyle kayitli.',
        );
      case 'invalid-credential':
        return Exception('Gecersiz kimlik bilgileri.');
      case 'operation-not-allowed':
        return Exception('Bu giris yontemi etkin degil.');
      case 'user-disabled':
        return Exception('Bu kullanici hesabi devre disi birakilmis.');
      case 'user-not-found':
        return Exception('Kullanici bulunamadi.');
      default:
        return Exception('Giris hatasi: ${e.message}');
    }
  }
}
