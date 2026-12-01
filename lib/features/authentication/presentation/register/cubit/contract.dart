import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../contributor_management/data/models/collaborator_model.dart';

class RegisterStates {
  String? name;
  String? email;
  final bool isObscured;
  final String? password;
  List<String>? skills;
  ExperienceLevel? selectedLevel;
  Map<String, String>? linksOfContributor;
  int workingHoursPerDay;
  int? reminderTime;
  Timer? timer;

  RegisterStates({
    this.isObscured = true,
    this.password,
    this.skills = const [],
    this.selectedLevel,
    this.linksOfContributor,
    this.workingHoursPerDay = 1,
    this.reminderTime,
    this.timer,
    this.email,
    this.name,
  });

  RegisterStates copyWith({
    bool? isObscured,
    String? password,
    List<String>? skills,
    ExperienceLevel? selectedLevel,
    Map<String, String>? linksOfContributor,
    int? workingHoursPerDay,
    int? pageIndex,
    int? reminderTime,
    Timer? timer,
    String? email,
    String? name,
  }) {
    return RegisterStates(
      isObscured: isObscured ?? this.isObscured,
      password: password ?? this.password,
      skills: skills ?? this.skills,
      selectedLevel: selectedLevel ?? this.selectedLevel,
      linksOfContributor: linksOfContributor ?? this.linksOfContributor,
      workingHoursPerDay: workingHoursPerDay ?? this.workingHoursPerDay,
      reminderTime: reminderTime ?? this.reminderTime,
      timer: timer ?? this.timer,
      email: email ?? this.email,
      name: name ?? this.name,
    );
  }
}

sealed class RegisterActions {}

class ChangeObscured extends RegisterActions {}

class ChangePasswordValue extends RegisterActions {
  final String value;

  ChangePasswordValue(this.value);
}

class AddToSkills extends RegisterActions {
  final String skill;

  AddToSkills(this.skill);
}

class SelectExperienceLevel extends RegisterActions {
  ExperienceLevel level;

  SelectExperienceLevel(this.level);
}

class RemoveFromSkills extends RegisterActions {
  final String skill;

  RemoveFromSkills(this.skill);
}

class AddToLinksList extends RegisterActions {
  BuildContext context;
  String link;
  String linkName;

  AddToLinksList(this.context, {required this.linkName, required this.link});
}

class RemoveFromLinksList extends RegisterActions {
  String linkName;

  RemoveFromLinksList(this.linkName);
}

class ChangeWorkingHoursPerDay extends RegisterActions {
  int hours;

  ChangeWorkingHoursPerDay(this.hours);
}

class SendVerificationMail extends RegisterActions {
  final String name;
  final String email;
  final String password;

  SendVerificationMail({
    required this.name,
    required this.email,
    required this.password,
  });
}

class StartTimer extends RegisterActions {}

class ResendVerificationEmailAgain extends RegisterActions {}

class CheckVerificationStatus extends RegisterActions {}

class SetContributorData extends RegisterActions {
  final ContributorModel contributor;

  SetContributorData({required this.contributor});
}

class CancelRegistrationProcess extends RegisterActions {
  final BuildContext context;

  CancelRegistrationProcess(this.context);
}

class ConfirmCancelRegistrationProcess extends RegisterActions {
  final BuildContext context;

  ConfirmCancelRegistrationProcess(this.context);
}

class SkipForSettingData extends RegisterActions {}

sealed class RegisterNavigations {}

class NavigateToLoginScreen extends RegisterNavigations {}

class NavigateToMainScreen extends RegisterNavigations {}

class NavigateToCheckVerificationScreen extends RegisterNavigations {}

class NavigateToSetContributorDataScreen extends RegisterNavigations {}

class ShowLoadingDialog extends RegisterNavigations {}

class HideLoadingDialog extends RegisterNavigations {}

class ShowSuccessDialog extends RegisterNavigations {
  final Color? color;
  final bool? dismissible;
  final bool? showCheckIcon;

  final String title;
  final String message;
  final String? buttonTitle;
  final void Function()? onPressed;

  ShowSuccessDialog({
    required this.title,
    required this.message,
    this.buttonTitle,
    this.onPressed,
    this.color = Colors.green,
    this.dismissible = false,
    this.showCheckIcon = true,
  });
}

class ShowFailDialog extends RegisterNavigations {
  final String title;
  final String message;
  final String? buttonTitle;
  final void Function()? onPressed;

  ShowFailDialog({
    required this.title,
    required this.message,
    this.buttonTitle,
    this.onPressed,
  });
}
