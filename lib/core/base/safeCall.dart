import 'dart:async';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'mapper.dart';

Future<Results<T>> safeCall<T>(Future<Results<T>> Function() call,) async {
  try {
    return await call();

  } on FirebaseAuthException catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: mapFirebaseAuthError(e.code),
    );

  } on FirebaseException catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: e.message ?? 'Firebase operation failed',
    );

  } on SocketException catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: 'No internet connection',
    );

  } on TimeoutException catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: 'Request timed out. Please try again.',
    );

  } on IOException catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: 'A network or file operation failed',
    );

  } on FormatException catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: 'Invalid data format',
    );

  } on Exception catch (e, st) {
    logError(e, st);

    return Failure(
      exception: e,
      message: 'Something went wrong. Please try again.',
    );
  }
}

