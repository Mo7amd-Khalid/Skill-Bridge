import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skill_bridge/core/di/di.dart';
import 'package:skill_bridge/core/routes/routes.dart';
import 'package:skill_bridge/core/utils/padding.dart';
import 'package:skill_bridge/features/authentication/presentation/register/cubit/cubit.dart';
import '../../../../core/const/keywords.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../shared_widgets/app_dialogs.dart';
import '../../../shared_widgets/custom_textFormField.dart';
import '../../../shared_widgets/get_strength_of_password.dart';
import '../../../shared_widgets/logo_widget.dart';
import '../../../shared_widgets/password_requirements.dart';
import '../../../validation/data_validation.dart';
import 'cubit/contract.dart';

class EmailAndPasswordScreen extends StatefulWidget {
  const EmailAndPasswordScreen({super.key});

  @override
  State<EmailAndPasswordScreen> createState() => _EmailAndPasswordScreenState();
}

class _EmailAndPasswordScreenState extends State<EmailAndPasswordScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RegisterCubit registerCubit = getIt();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();


  @override
  void initState() {
    registerCubit.navigation.listen((event) {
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
        case NavigateToCheckVerificationScreen():
          Navigator.pushNamedAndRemoveUntil(context, Routes.checkVerificationScreen, arguments: registerCubit, (route) => false);
        case NavigateToSetContributorDataScreen():
        case NavigateToMainScreen():

      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: registerCubit,
      child: Scaffold(
        appBar: AppBar(
            leadingWidth: 40.w,
            title: logoWidget(),
        ),
        body: Center(
          child: BlocBuilder<RegisterCubit, RegisterStates>(
            builder: (context, state) => Form(
              key: formKey,
              child: Column(
                spacing: 10.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppKeywords.welcomeMessageForRegister,
                    style: AppTextStyles.text26w600.copyWith(fontSize: 26.sp),
                  ),
                  Text(
                    AppKeywords.descriptionForRegister,
                    style: AppTextStyles.text16w400.copyWith(
                      fontSize: 16.sp,
                      color: AppColors.darkTextMuted,
                    ),
                  ),
                  15.verticalSpace,
                  Expanded(
                    child: SingleChildScrollView(
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.all(12),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.darkSurfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            spacing: 12.h,
                            children: [
                              CustomTextFormField(
                                controller: nameController,
                                validator: (value) {
                                  return DataValidation.nameValidation(value!);
                                },
                                title: AppKeywords.name,
                                keyboardType: TextInputType.name,
                                prefix: Icon(
                                  Icons.person_2_outlined,
                                  color: AppColors.darkTextMuted,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.error),
                                ),
                                hint: Text(
                                  AppKeywords.hintForName,
                                  style: AppTextStyles.text14w400.copyWith(
                                    color: AppColors.darkTextMuted,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ),
                              CustomTextFormField(
                                controller: emailController,
                                validator: (value) {
                                  return DataValidation.emailValidation(value!);
                                },
                                title: AppKeywords.email,
                                keyboardType: TextInputType.emailAddress,
                                prefix: Icon(
                                  Icons.email_outlined,
                                  color: AppColors.darkTextMuted,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.error),
                                ),
                                hint: Text(
                                  AppKeywords.hintForEmail,
                                  style: AppTextStyles.text14w400.copyWith(
                                    color: AppColors.darkTextMuted,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ),
                              CustomTextFormField(
                                onChanged: (val) {
                                  registerCubit.doAction(ChangePasswordValue(val));
                                },
                                controller: passwordController,
                                title: AppKeywords.password,
                                isObscured: state.isObscured,
                                keyboardType: TextInputType.visiblePassword,
                                prefix: Icon(
                                  Icons.lock_outline,
                                  color: AppColors.darkTextMuted,
                                ),
                                suffix: IconButton(
                                  onPressed: () {
                                    registerCubit.doAction(ChangeObscured());
                                  },
                                  icon: Icon(
                                    state.isObscured
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.error),
                                ),
                                hint: Text(
                                  AppKeywords.hintForPassword,
                                  style: AppTextStyles.text14w400.copyWith(
                                    color: AppColors.darkTextMuted,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ),
                              Row(
                                children: List.generate(5, (index) {
                                  int strength = GetStrengthOfPassword.strength(
                                    state.password ?? "",
                                  );
                                  final isActive = index < strength;

                                  return Expanded(
                                    child: Container(
                                      height: 4.h,
                                      margin: EdgeInsets.only(
                                        right: index == 4 ? 0 : 3,
                                      ),
                                      color: isActive
                                          ? (strength <= 2
                                          ? AppColors.error
                                          : strength <= 4
                                          ? AppColors.warning
                                          : AppColors.success)
                                          : AppColors.darkTextSecondary,
                                    ),
                                  );
                                }),
                              ),
                              if (state.password != null &&
                                  state.password!.isNotEmpty)
                                passwordRequirements(
                                  hasUppercase: GetStrengthOfPassword.hasUppercase(
                                    state.password!,
                                  ),
                                  hasLowercase: GetStrengthOfPassword.hasLowercase(
                                    state.password!,
                                  ),
                                  hasDigit: GetStrengthOfPassword.hasDigit(
                                    state.password!,
                                  ),
                                  hasSpecialCharacter: GetStrengthOfPassword.hasSpecialCharacter(
                                    state.password!,
                                  ),
                                  hasMinLength: GetStrengthOfPassword.hasMinLength(
                                    state.password!,
                                  ),
                                ),
                              CustomTextFormField(
                                controller: confirmPasswordController,
                                validator: (value) {
                                  return DataValidation.rePasswordValidation(
                                    value!,
                                    passwordController.text,
                                  );
                                },
                                title: AppKeywords.confirmationPassword,
                                isObscured: state.isObscured,
                                keyboardType: TextInputType.visiblePassword,
                                prefix: Icon(
                                  Icons.lock_outline,
                                  color: AppColors.darkTextMuted,
                                ),
                                suffix: IconButton(
                                  onPressed: () {
                                    registerCubit.doAction(ChangeObscured());
                                  },
                                  icon: Icon(
                                    state.isObscured
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: AppColors.darkTextMuted,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.error),
                                ),
                                hint: Text(
                                  AppKeywords.hintForPassword,
                                  style: AppTextStyles.text14w400.copyWith(
                                    color: AppColors.darkTextMuted,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.circular(12),
                                      ),
                                    ),
                                    onPressed: (){
                                      if(formKey.currentState!.validate() &&
                                          GetStrengthOfPassword.strength(state.password ?? "",) == 5 )
                                      {
                                        registerCubit.doAction(SendVerificationMail(
                                            name: nameController.text,
                                            email: emailController.text,
                                            password: passwordController.text
                                        ));
                                      }
                                    },
                                    child: Text(AppKeywords.continueWord)),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ).constPaddingForPage(),
            ),
          ),
        ).fadeInDown(),
      ),
    );
  }
  @override
  void dispose() {
    formKey.currentState?.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}




















