import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/core/const/sharedPreferencesKeys.dart';
import 'package:skill_bridge/features/authentication/data/datasource/contract/auth_remote_datasource.dart';
import 'package:skill_bridge/features/authentication/domain/repository/auth_repo.dart';
import '../datasource/contract/local_datasource.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDatasource _authRemoteDatasource;
  final FirebaseAuth _firebaseAuth;
  final LocalDatasource _localDatasource;

  AuthRepoImpl(
    this._authRemoteDatasource,
    this._firebaseAuth,
    this._localDatasource,
  );

  @override
  Future<Results<UserCredential>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    var response = await _authRemoteDatasource.register(
      email: email,
      password: password,
    );
    switch (response) {
      case Success<UserCredential>():
        {
          await _authRemoteDatasource.sendVerificationEmail();
          await _firebaseAuth.currentUser!.updateDisplayName(name);
          return Success(data: response.data);
        }
      case Failure<UserCredential>():
        return Failure(
          exception: response.exception,
          message: response.message,
        );
    }
  }

  @override
  Future<void> sendVerificationEmail() {
    return _authRemoteDatasource.sendVerificationEmail();
  }

  @override
  Future<Results<bool>> checkVerificationStatus() async {
    await _firebaseAuth.currentUser!.reload();
    var isVerified = _firebaseAuth.currentUser!.emailVerified;
    if (isVerified) {
      return Success(data: isVerified, message: "Email verified successfully");
    } else {
      return Failure(exception: Exception(), message: "Email not verified");
    }
  }

  @override
  Future<Results<UserCredential>> login({
    required String email,
    required String password,
  }) async {
    var loginResponse = await _authRemoteDatasource.login(email: email, password: password);
    switch(loginResponse) {
      case Success<UserCredential>():
        _firebaseAuth.currentUser!.reload();
        bool isVerified = _firebaseAuth.currentUser!.emailVerified;
        if(isVerified)
          {
            return Success(data: loginResponse.data, message: "Login Successful");
          }
        else
          {
            await _authRemoteDatasource.logout();
            return Failure(exception: Exception(), message: "Email not verified");
          }
      case Failure<UserCredential>():
        return Failure(exception: loginResponse.exception, message: loginResponse.message);
    }
  }

  @override
  Future<Results<void>> updatePassword({required String newPassword}) async{
    var response = await _authRemoteDatasource.updatePassword(newPassword: newPassword);
    switch (response) {
      case Success<void>():
        return Success(message: response.message);
      case Failure<void>():
        return Failure(exception: response.exception, message: response.message);
    }
  }

  @override
  Future<Results<void>> logout() async{
    var response = await _authRemoteDatasource.logout();
    switch(response) {
      case Success<void>():
        await _localDatasource.saveDataInSharedPreferences(SharedPreferencesKeys.loginKey, false);
        return Success(message: response.message);
      case Failure<void>():
        return Failure(exception: response.exception, message: response.message);
    }
  }

  @override
  Future<Results<void>> logoutAndDelete({required BuildContext context}) async{
    var response = await _authRemoteDatasource.delete();
    switch(response) {
      case Success<void>():
        await _localDatasource.saveDataInSharedPreferences(SharedPreferencesKeys.loginKey, false);
        return Success(message: response.message);
      case Failure<void>():
        return Failure(exception: response.exception, message: response.message);
    }
  }

  @override
  Future<Results<void>> resetPassword({required String email}) async{
    var resetPasswordResponse = await _authRemoteDatasource.resetPassword(email: email);
    switch(resetPasswordResponse) {
      case Success<void>():
        return Success(message: resetPasswordResponse.message);
      case Failure<void>():
        return Failure(exception: resetPasswordResponse.exception, message: resetPasswordResponse.message);
    }

  }
}
