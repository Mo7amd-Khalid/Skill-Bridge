import 'package:flutter/foundation.dart';

String mapFirebaseAuthError(String code) {
  switch (code) {
    case 'email-already-in-use':
      return 'This email is already registered';

    case 'invalid-email':
      return 'Invalid email address';

    case 'weak-password':
      return 'Password is too weak';

    case 'user-not-found':
      return 'Account not found';

    case 'wrong-password':
      return 'Incorrect email or password';

    case 'invalid-credential':
      return 'Invalid email or password';

    case 'user-disabled':
      return 'This account has been disabled';

    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';

    case 'network-request-failed':
      return 'Check your internet connection';

    case 'operation-not-allowed':
      return 'This authentication method is not enabled';

    case 'requires-recent-login':
      return 'Please log in again to perform this action';

    case 'account-exists-with-different-credential':
      return 'An account already exists with a different sign-in method';

    case 'credential-already-in-use':
      return 'This credential is already associated with another account';

    case 'user-token-expired':
      return 'Your session has expired. Please log in again.';

    case 'email-not-verified':
      return 'Please verify your email address first';

    default:
      return 'Authentication failed. Please try again.';
  }
}

// Debug Logging
void logError(Object error, StackTrace stackTrace) {
  if (kDebugMode) {
    debugPrint('Error: $error');
    debugPrintStack(stackTrace: stackTrace);
  }}