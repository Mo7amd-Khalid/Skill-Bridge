import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/core/base/safeCall.dart';
import 'package:skill_bridge/features/authentication/data/datasource/contract/auth_remote_datasource.dart';

@Injectable(as: AuthRemoteDatasource)
class AuthRemoteDatasourceImpl implements AuthRemoteDatasource{

  final FirebaseAuth _firebaseAuth;

  AuthRemoteDatasourceImpl(this._firebaseAuth);
  @override
  Future<Results<UserCredential>> register({required String email, required String password}) {
    return safeCall(()async{
      var response = await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      return Success(data: response);
    });
  }

  @override
  Future<void> sendVerificationEmail() async{
    await _firebaseAuth.currentUser?.sendEmailVerification();
  }

  @override
  Future<Results<UserCredential>> login({required String email, required String password}) {
    return safeCall(()async{
      var response = await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      return Success(data: response);
    });
  }

  @override
  Future<Results<void>> updatePassword({required String newPassword}) {
    return safeCall(()async{
      await _firebaseAuth.currentUser?.updatePassword(newPassword);
      return Success(message: "Password updated successfully");
    });
  }

  @override
  Future<Results<void>> logout() {
    return safeCall(()async{
      await _firebaseAuth.signOut();
      return Success(message: "Logged out successfully");
    });
  }

  @override
  Future<Results<void>> delete() {
    return safeCall(()async{
      await _firebaseAuth.currentUser?.delete();
      return Success(message: "Account deleted successfully");
    });
  }

  @override
  Future<Results<void>> resetPassword({required String email}) {
    return safeCall(()async{
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return Success(message: "Password reset email sent successfully");
    });
  }
}