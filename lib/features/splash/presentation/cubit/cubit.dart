import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skill_bridge/core/base/base_cubit.dart';
import 'package:skill_bridge/core/const/sharedPreferencesKeys.dart';

import 'contract.dart';

@injectable
class SplashCubit extends BaseCubit<void, SplashActions, SplashNavigations>{
  SplashCubit(this._firebaseAuth, this._preferences) : super(null);

  final FirebaseAuth _firebaseAuth;
  final SharedPreferences _preferences;

  @override
  Future<void> doAction(SplashActions action) async{
    switch(action){
      case GoToTheNextScreen():
        _goToTheNextScreen();
    }
  }

  void _goToTheNextScreen() async{
    if(_preferences.getBool(SharedPreferencesKeys.onboardingKey)??false)
      {
        var user = _firebaseAuth.currentUser;
        if(user == null)
        {
          emitNavigation(NavigateToLoginScreen());
        }
        else if(user.emailVerified)
        {
          emitNavigation(NavigateToMainScreen());
        }
        else
        {
          emitNavigation(NavigateToCheckVerificationScreen());
        }
      }
    else
      {
        emitNavigation(NavigateToOnboardingScreen());
      }
  }
}

