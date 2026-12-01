import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skill_bridge/core/di/di.dart';
import 'package:skill_bridge/core/routes/routes.dart';
import 'package:skill_bridge/core/utils/padding.dart';
import 'package:skill_bridge/features/profile/presentation/cubit/cubit.dart';
import 'package:skill_bridge/features/shared_widgets/app_dialogs.dart';
import '../../../core/theme/app_colors.dart';
import 'cubit/contract.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  final ProfileCubit _profileCubit = getIt();

  @override
  void initState() {
    _profileCubit.navigation.listen((event) {
      switch(event) {
        case NavigateToLoginScreen():
          Navigator.pushNamedAndRemoveUntil(context, Routes.loginScreen, (route) => false);
        case ShowSuccessDialog():
          AppDialogs.successDialog(
              context: context,
              title: event.title,
              message: event.message,
              buttonTitle: event.buttonTitle!,
              onPressed: event.onPressed,
            color: event.title == "Logout" ? AppColors.error : AppColors.success,
            dismissible: true,
            showCheckIcon: event.title == "Logout" ? false : true,
          );
        case ShowErrorDialog():
          AppDialogs.errorDialog(
            context: context,
            title: event.title,
            message: event.message,
            buttonTitle: event.buttonTitle!,
          );
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _profileCubit,
      child: BlocBuilder<ProfileCubit, ProfileStates>(
        builder: (context, state) => Column(
          children: [
            Expanded(child: Container()),
            FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.error,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(14),
                ),
                onPressed: (){
                  _profileCubit.doAction(Logout(context));
                },
                child: Row(
              children: [
                Icon(Icons.logout_outlined, color: AppColors.white),
                Text("Logout"),
              ],
            ))
          ],
        ).constPaddingForPage(),
      ),
    );
  }
}
