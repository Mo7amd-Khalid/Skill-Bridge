import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/base_cubit.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/features/authentication/domain/repository/auth_repo.dart';

import 'contract.dart';

@injectable
class ForgetPasswordCubit extends BaseCubit<ForgetPasswordStates, ForgetPasswordActions, ForgetPasswordNavigations>{
  ForgetPasswordCubit(this._authRepo) : super(ForgetPasswordStates());

  final AuthRepo _authRepo;

  @override
  Future<void> doAction(ForgetPasswordActions action) async{
    switch (action) {

      case StartTimer():
        _startTimer();
      case SendResetPasswordEmail():
        _sendResetPasswordEmail(action.email);
    }
  }

  void _startTimer() {
    emit(state.copyWith(reminderTime: 60));
    emit(state.copyWith(timer: Timer.periodic(Duration(seconds: 1),(timer){
      if(state.reminderTime! > 0){
        emit(state.copyWith(reminderTime: state.reminderTime! - 1));
      }
      else
      {
        timer.cancel();
        emit(state.copyWith(timer: null));
      }
    })));

  }

  void _sendResetPasswordEmail(String email) async{
    emitNavigation(ShowLoadingDialog());
    var response = await _authRepo.resetPassword(email: email);
    switch(response)
        {
      case Success<void>():
        _startTimer();
        emitNavigation(ShowSuccessDialog(
            title: "Reset Password",
            message: "Reset Password sent successfully. If an account exists with this email, a password reset link has been sent. Please check your email and follow the instructions to reset your password.",
            buttonTitle: "OK",
          onPressed: () => emitNavigation(NavigateToLoginScreen()),
        ));
      case Failure<void>():
        emitNavigation(ShowFailDialog(
          title: "Reset Password",
          message: response.message!,
          buttonTitle: "OK",
        ));
    }
  }



}