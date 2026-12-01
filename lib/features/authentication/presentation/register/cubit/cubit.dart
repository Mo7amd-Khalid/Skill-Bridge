import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/core/const/keywords.dart';
import 'package:skill_bridge/core/theme/app_colors.dart';
import '../../../../../core/base/base_cubit.dart';
import '../../../../contributor_management/data/models/collaborator_model.dart';
import '../../../domain/repository/auth_repo.dart';
import '../../../domain/repository/contributor_repo.dart';
import 'contract.dart';

@injectable
class RegisterCubit
    extends BaseCubit<RegisterStates, RegisterActions, RegisterNavigations> {

  final AuthRepo _authRepo;
  final FirebaseAuth _firebaseAuth;
  final ContributorRepo _contributorRepo;

  RegisterCubit(this._authRepo, this._contributorRepo, this._firebaseAuth) : super(RegisterStates());

  @override
  Future<void> doAction(RegisterActions action) async {
    switch (action) {
      case ChangeObscured():
        _changeObscured();
      case ChangePasswordValue():
        _changePasswordValue(action.value);
      case AddToSkills():
        _addToSkills(action.skill);
      case RemoveFromSkills():
        _removeFromSkills(action.skill);
      case SelectExperienceLevel():
        _selectExperienceLevel(action.level);
      case AddToLinksList():
        _addToLinksList(action.context, action.link, action.linkName);
      case RemoveFromLinksList():
        _removeFromLinksList(action.linkName);
      case ChangeWorkingHoursPerDay():
        _changeWorkingHoursPerDay(action.hours);
      case SendVerificationMail():
        _sendVerificationMail(action.name, action.email, action.password);
      case StartTimer():
        _startTimer();
      case ResendVerificationEmailAgain():
        _resendVerificationEmailAgain();
      case CheckVerificationStatus():
        _checkVerificationStatus();
      case SetContributorData():
        _setContributorData(action.contributor);
      case ConfirmCancelRegistrationProcess():
        _confirmCancelRegistrationProcess(action.context);
      case CancelRegistrationProcess():
        _cancelRegistrationProcess(action.context);
      case SkipForSettingData():
        _skipForSettingData();
    }
  }

  void _changeObscured() {
    emit(state.copyWith(isObscured: !state.isObscured));
  }

  void _changePasswordValue(String value) {
    emit(state.copyWith(password: value));
  }


  void _addToSkills(String skill) {
    emit(state.copyWith(skills: (state.skills ?? [])..add(skill)));
  }

  void _selectExperienceLevel(ExperienceLevel level) {
    emit(state.copyWith(selectedLevel: level));
  }

  void _removeFromSkills(String skill) {
    emit(state.copyWith(skills: (state.skills ?? [])..remove(skill)));
  }

  void _addToLinksList(
    BuildContext context,
    String link,
    String linkName,
  ) {
    if ((state.linksOfContributor ?? {}).containsKey(linkName)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
          SnackBar(
          content: Text(AppKeywords.addLinkErrorMessage),
        backgroundColor: AppColors.error,
        showCloseIcon: true,
      ));
    }
    else
      {
        Map<String, String> newMap = state.linksOfContributor ?? {};
        newMap.addAll({linkName: link});
        emit(state.copyWith(linksOfContributor: newMap));
      }

  }

  void _removeFromLinksList(String linkName) {
    Map<String, String> newMap = state.linksOfContributor ?? {};
    newMap.remove(linkName);
    emit(state.copyWith(linksOfContributor: newMap));
  }

  void _changeWorkingHoursPerDay(int hours) {
    emit(state.copyWith(workingHoursPerDay: hours));
  }

  void _sendVerificationMail(String name, String email, String password) async{
    emitNavigation(ShowLoadingDialog());
    var response = await _authRepo.register(name: name, email: email, password: password);
    emitNavigation(HideLoadingDialog());
    switch (response) {
      case Success<UserCredential>():
        {
          emitNavigation(NavigateToCheckVerificationScreen());
        }
      case Failure<UserCredential>():
        {
          emitNavigation(ShowFailDialog(
            title: "Sent Verification Failed",
            message: response.message!,
            buttonTitle: AppKeywords.tryAgain,
          ));
        }
    }
  }

  void _startTimer() {
    emit(state.copyWith(reminderTime: 60, email: _firebaseAuth.currentUser!.email, name: _firebaseAuth.currentUser!.displayName));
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

  void _resendVerificationEmailAgain() async{
    _startTimer();
    await _authRepo.sendVerificationEmail();
  }


  void _checkVerificationStatus() async{
    emitNavigation(ShowLoadingDialog());
    var response = await _authRepo.checkVerificationStatus();
    emitNavigation(HideLoadingDialog());
    switch (response) {
      case Success<bool>():
        emitNavigation(ShowSuccessDialog(
            title: "Verification Successful",
            message: response.message!,
            buttonTitle: AppKeywords.continueWord,
          onPressed: () => emitNavigation(NavigateToSetContributorDataScreen())
        )
        );
      case Failure<bool>():
        emitNavigation(ShowFailDialog(
          title: "Verification Failed",
            message: response.message!,
            buttonTitle: AppKeywords.tryAgain
        ));
    }
  }

  void _setContributorData(ContributorModel contributor) async{
    emitNavigation(ShowLoadingDialog());
    var setDataResponse = await _contributorRepo.setContributorData(contributor);
    emitNavigation(HideLoadingDialog());
    switch (setDataResponse) {
      case Success<void>():
        emitNavigation(ShowSuccessDialog(
            title: "Registration Successful",
            message: setDataResponse.message!,
            buttonTitle: AppKeywords.continueWord,
            onPressed: () => emitNavigation(NavigateToMainScreen())
        ));
      case Failure<void>():
        emitNavigation(ShowFailDialog(
            title: "Registration Failed",
            message:setDataResponse.message!,
            buttonTitle: AppKeywords.tryAgain
        ));
    }
  }

  void _confirmCancelRegistrationProcess(BuildContext context) async{
    await _authRepo.logoutAndDelete(context: context);
    emitNavigation(NavigateToLoginScreen());
  }

  void _cancelRegistrationProcess(BuildContext context) {
    emitNavigation(ShowSuccessDialog(
        title: AppKeywords.cancelRegistration,
        message: AppKeywords.cancelRegistrationMessage,
        buttonTitle: AppKeywords.cancel,
        color: AppColors.error,
        showCheckIcon: false,
        dismissible: true,
        onPressed: () => _confirmCancelRegistrationProcess(context),
    ));
  }

  void _skipForSettingData() {
    emitNavigation(ShowSuccessDialog(
        title: "Skip set data",
        message: "Are you sure you want to skip setting data?",
        buttonTitle: "Skip",
        dismissible: true,
        showCheckIcon: false,
        onPressed: () => emitNavigation(NavigateToMainScreen(),)
    ));
  }

}
