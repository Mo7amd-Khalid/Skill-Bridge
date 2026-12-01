import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:skill_bridge/core/base/results.dart';

abstract class AuthRepo {
  Future<Results<UserCredential>> register({required String name, required String email,required String password});
  Future<Results<UserCredential>> login({required String email, required String password});
  Future<void> sendVerificationEmail();
  Future<Results<bool>> checkVerificationStatus();
  Future<Results<void>> updatePassword({required String newPassword});
  Future<Results<void>> logout();
  Future<Results<void>> logoutAndDelete({required BuildContext context});
  Future<Results<void>> resetPassword({required String email});
}