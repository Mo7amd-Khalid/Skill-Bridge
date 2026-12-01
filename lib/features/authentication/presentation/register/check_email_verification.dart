import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skill_bridge/core/utils/padding.dart';
import 'package:skill_bridge/features/authentication/presentation/register/cubit/cubit.dart';
import '../../../../core/const/assets.dart';
import '../../../../core/const/keywords.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../shared_widgets/app_dialogs.dart';
import 'cubit/contract.dart';

class CheckEmailVerification extends StatefulWidget {
  const CheckEmailVerification({super.key});

  @override
  State<CheckEmailVerification> createState() => _CheckEmailVerificationState();
}

class _CheckEmailVerificationState extends State<CheckEmailVerification> {
  String _formattedTime(int remainingSeconds) {
    final minutes = (remainingSeconds ~/ 60)
        .toString()
        .padLeft(2, '0');
    final seconds = (remainingSeconds % 60)
        .toString()
        .padLeft(2, '0');

    return '$minutes:$seconds';
  }



  @override
  void initState() {
    context.read<RegisterCubit>().doAction(StartTimer());
    context.read<RegisterCubit>().navigation.listen((event) {
      switch (event) {
        case NavigateToLoginScreen():
          Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.loginScreen,
                (route) => false,
          );
        case ShowLoadingDialog():
          AppDialogs.loadingDialog(
              context: context,
              loadingMessage: AppKeywords.pleaseWait);
        case ShowFailDialog():
          AppDialogs.errorDialog(
            context: context,
            title: AppKeywords.registrationFailed,
            message: event.message,
            buttonTitle: AppKeywords.tryAgain,
          );
        case HideLoadingDialog():
          Navigator.pop(context);
        case ShowSuccessDialog():
          AppDialogs.successDialog(context: context,
            title: event.title,
            message: event.message,
            buttonTitle: event.buttonTitle!,
            onPressed: event.onPressed,
            color: event.title == "Cancel Registration" ? AppColors.error : AppColors.success,
            dismissible: event.title == "Cancel Registration" ? true : false,
            showCheckIcon: event.title == "Cancel Registration" ? false : true,
          );
        case NavigateToSetContributorDataScreen():
          Navigator.pushNamedAndRemoveUntil(context, Routes.setContributorDataScreen, arguments: context.read<RegisterCubit>(), (route) => false);
        case NavigateToMainScreen():
        case NavigateToCheckVerificationScreen():
      }
    });

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          context.read<RegisterCubit>().doAction(CancelRegistrationProcess(context));
        }, icon: Icon(Icons.arrow_back_ios, color: AppColors.primary,)),
      ),
      body: BlocBuilder<RegisterCubit, RegisterStates>(
        builder: (context, state) =>  SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Image.asset(
                  AppImages.emailVerificationLogo,
                  width: 250.w,
                  height: 250.h,
                ),
              ),
              Text(AppKeywords.verifyYourMail, style: AppTextStyles.text26w600.copyWith(fontSize: 26.sp),),
              Text(AppKeywords.sendVerificationEmail(state.email ?? ""),
                textAlign: TextAlign.center,
                style: AppTextStyles.text16w400.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.darkTextMuted,
                ),
              ),
              20.verticalSpace,
              SizedBox(
                  width:double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: state.timer!.isActive ? AppColors.darkSurface : AppColors.primary,
                      padding: EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    onPressed: (){
                      if(!state.timer!.isActive)
                      {
                        context.read<RegisterCubit>().doAction(ResendVerificationEmailAgain());
                      }
                    },
                    child: state.timer!.isActive ? Text(
                      "${AppKeywords.resendAgain}: ${_formattedTime(state.reminderTime!)}",
                      style: AppTextStyles.text14w400.copyWith(
                        fontSize: 14.sp,
                      ),
                    ) : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 5.w,
                      children: [
                        Icon(Icons.replay_outlined),
                        Text(AppKeywords.resendVerificationEmail, style: AppTextStyles.text14w400.copyWith(fontSize: 14.sp)),
                      ],
                    ),)),
              20.verticalSpace,
              SizedBox(
                  width:double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: AppColors.primary),
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    onPressed: (){
                      context.read<RegisterCubit>().doAction(CheckVerificationStatus());
                    },
                    child: Text(AppKeywords.iHaveVerifiedMyEmailAddress, style: AppTextStyles.text14w400.copyWith(fontSize: 14.sp)),)
              ),
            ],
          ).constPaddingForPage().fadeInDown(),
        ),
      ),
    );
  }
}
