
import 'package:firebase_auth/firebase_auth.dart';
import 'package:skill_bridge/core/base/results.dart';

abstract class AuthRemoteDatasource {
  Future<Results<UserCredential>> register({required String email, required String password});
  Future<Results<UserCredential>> login({required String email, required String password});
  Future<void> sendVerificationEmail();
  Future<Results<void>> updatePassword({required String newPassword});
  Future<Results<void>> logout();
  Future<Results<void>> delete();
  Future<Results<void>> resetPassword({required String email});
}