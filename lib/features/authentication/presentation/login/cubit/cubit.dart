import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/base_cubit.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/features/authentication/domain/repository/auth_repo.dart';
import 'package:skill_bridge/features/authentication/presentation/login/cubit/contract.dart';


@injectable
class LoginCubit extends BaseCubit<LoginStates, LoginActions, LoginNavigations>
{
  LoginCubit(this._authRepo) : super(LoginStates());

  final AuthRepo _authRepo;

  @override
  Future<void> doAction(LoginActions action) async{
    switch (action) {
      case ChangeObscured():
        _changeObscured();
      case ChangePasswordValue():
        _changePasswordValue(action.value);
      case ChangeReminderMe():
        _changeReminderMe();
      case GoToRegisterScreen():
        _goToRegisterScreen();
      case GoToForgetPasswordScreen():
        _goToForgetPasswordScreen();
      case LoginProcess():
        _loginProcess(action.email, action.password);
    }
  }

  void _changeObscured() {
    emit(state.copyWith(isObscured: !state.isObscured));
  }

  void _changePasswordValue(String value) {
    emit(state.copyWith(password: value));
  }

  void _changeReminderMe() {
    emit(state.copyWith(reminderMe: !state.reminderMe));
  }

  void _goToForgetPasswordScreen() {
    emitNavigation(NavigateToForgetPasswordScreen());
  }

  void _goToRegisterScreen() {
    emitNavigation(NavigateToRegisterScreen());
  }

  void _loginProcess(String email, String password) async{
    emitNavigation(ShowLoadingDialog());
    var response = await _authRepo.login(email: email, password: password);
    switch(response) {
      case Success<UserCredential>():
        emitNavigation(NavigateToHomeScreen(id: response.data!.user!.uid));
      case Failure<UserCredential>():
        emitNavigation(ShowFailDialog(message: response.message!));
    }
  }

}