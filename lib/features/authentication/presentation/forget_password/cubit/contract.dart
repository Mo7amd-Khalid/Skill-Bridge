import 'dart:async';

class ForgetPasswordStates {
  int? reminderTime;
  Timer? timer;

  ForgetPasswordStates({this.reminderTime, this.timer});

  ForgetPasswordStates copyWith({int? reminderTime, Timer? timer})
  {
    return ForgetPasswordStates(
      reminderTime: reminderTime ?? this.reminderTime,
      timer: timer ?? this.timer,
    );
  }
}

sealed class ForgetPasswordActions{}
class StartTimer extends ForgetPasswordActions{}
class SendResetPasswordEmail extends ForgetPasswordActions{
  final String email;
  SendResetPasswordEmail({required this.email});
}

sealed class ForgetPasswordNavigations{}
class NavigateToLoginScreen extends ForgetPasswordNavigations{}
class ShowLoadingDialog extends ForgetPasswordNavigations{}
class ShowSuccessDialog extends ForgetPasswordNavigations{
  final String title;
  final String message;
  final String? buttonTitle;
  final void Function()? onPressed;
  ShowSuccessDialog({required this.title, required this.message, this.buttonTitle, this.onPressed});
}
class ShowFailDialog extends ForgetPasswordNavigations{
  final String title;
  final String message;
  final String? buttonTitle;
  final void Function()? onPressed;
  ShowFailDialog({required this.title, required this.message, this.buttonTitle, this.onPressed});
}

// نعمل مرتجعة بسيطة بس قبل ما نرفع البرانش