
class LoginStates{
  bool isObscured;
  bool reminderMe;
  String? password;

  LoginStates({this.isObscured = true, this.password, this.reminderMe = false});
  LoginStates copyWith({bool? isObscured, String? password, bool? reminderMe}) {
    return LoginStates(
      isObscured: isObscured ?? this.isObscured,
      password: password ?? this.password,
      reminderMe: reminderMe ?? this.reminderMe,
    );
  }
}

sealed class LoginActions{}
class ChangeObscured extends LoginActions{}
class ChangeReminderMe extends LoginActions{}
class ChangePasswordValue extends LoginActions{
  final String value;
  ChangePasswordValue(this.value);
}
class GoToRegisterScreen extends LoginActions{}
class LoginProcess extends LoginActions{
  String email;
  String password;
  LoginProcess({required this.email,required this.password});

}
class GoToForgetPasswordScreen extends LoginActions{}

sealed class LoginNavigations{}
class NavigateToHomeScreen extends LoginNavigations{
  String id;
  NavigateToHomeScreen({required this.id});
}
class NavigateToRegisterScreen extends LoginNavigations{}
class NavigateToForgetPasswordScreen extends LoginNavigations{}
class ShowFailDialog extends LoginNavigations{
  final String message;
  ShowFailDialog({required this.message});
}
class ShowLoadingDialog extends LoginNavigations{}
