import 'package:flutter/material.dart';

class ProfileStates{}

sealed class ProfileActions{}

class ConfirmLogout extends ProfileActions{}
class Logout extends ProfileActions{
  final BuildContext context;
  Logout(this.context);
}

sealed class ProfileNavigations{}
class NavigateToLoginScreen extends ProfileNavigations{}
class ShowSuccessDialog extends ProfileNavigations{
  final String title;
  final String message;
  final String? buttonTitle;
  final void Function()? onPressed;
  ShowSuccessDialog({required this.title, required this.message, this.buttonTitle, this.onPressed});
}
class ShowErrorDialog extends ProfileNavigations{
  final String title;
  final String message;
  final String? buttonTitle;
  final void Function()? onPressed;
  ShowErrorDialog({required this.title, required this.message, this.buttonTitle, this.onPressed});

}