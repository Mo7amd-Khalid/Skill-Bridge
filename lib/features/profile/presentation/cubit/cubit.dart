import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:skill_bridge/core/base/results.dart';
import 'package:skill_bridge/features/profile/presentation/cubit/contract.dart';

import '../../../../core/base/base_cubit.dart';
import '../../../authentication/domain/repository/auth_repo.dart';


@injectable
class ProfileCubit extends BaseCubit<ProfileStates, ProfileActions, ProfileNavigations>{
  ProfileCubit(this._authRepo) : super(ProfileStates());

  final AuthRepo _authRepo;

  @override
  Future<void> doAction(ProfileActions action) async{
    switch(action) {
      case Logout():
        _logout(action.context);
      case ConfirmLogout():
        _confirmLogout();
    }
  }

  void _logout(BuildContext context) async{
    emitNavigation(ShowSuccessDialog(
      title: "Logout",
      message: "Are you sure you want to logout?",
      buttonTitle: "Logout",
      onPressed: () => _confirmLogout()
    ));
  }

  void _confirmLogout() async{
    var response = await _authRepo.logout();
    switch (response) {
      case Success<void>():
        emitNavigation(NavigateToLoginScreen());
      case Failure<void>():
        emitNavigation(ShowErrorDialog(
          title: "Logout Failed",
          message: response.message!,
          buttonTitle: "Try Again",
        ));
    }
  }
}