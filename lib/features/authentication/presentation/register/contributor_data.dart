import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/const/keywords.dart';
import '../../../../core/const/skills_list.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/padding.dart';
import '../../../contributor_management/data/models/collaborator_model.dart';
import '../../../shared_widgets/app_dialogs.dart';
import '../../../shared_widgets/custom_textFormField.dart';
import '../../../validation/data_validation.dart';
import 'cubit/contract.dart';
import 'cubit/cubit.dart';

class ContributorData extends StatefulWidget {
  const ContributorData({super.key});

  @override
  State<ContributorData> createState() => _ContributorDataState();
}

class _ContributorDataState extends State<ContributorData> {

  final GlobalKey<FormState> dialogKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController cvController = TextEditingController();
  final TextEditingController linkNameController = TextEditingController();
  final TextEditingController linkController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    context.read<RegisterCubit>().navigation.listen((event) {
      switch (event) {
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
            color: event.color!,
            dismissible: event.dismissible!,
            showCheckIcon: event.showCheckIcon!,
          );
        case NavigateToMainScreen():
          Navigator.pushNamedAndRemoveUntil(context, Routes.mainLayoutScreen, (route) => false);
        case NavigateToCheckVerificationScreen():
        case NavigateToSetContributorDataScreen():
          case NavigateToLoginScreen():
      }
    });

    context.read<RegisterCubit>().state.skills = [];
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contributor Data"),
        actions: [
          TextButton(onPressed: (){
            context.read<RegisterCubit>().doAction(SkipForSettingData());
          }, child: Text("SKIP"))
        ],
      ),
      body: BlocBuilder<RegisterCubit, RegisterStates>(
        builder: (_, state) => Container(
          padding: EdgeInsets.all(12),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.darkSurfaceElevated,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(12),
            child: Form(
              key: formKey,
              child: Column(
                spacing: 10.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextFormField(
                    controller: titleController,
                    validator: (value) {
                      return DataValidation.nameValidation(value!);
                    },
                    title: AppKeywords.title,
                    keyboardType: TextInputType.text,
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
                      AppKeywords.hintForTitle,
                      style: AppTextStyles.text14w400.copyWith(
                        color: AppColors.darkTextMuted,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  CustomTextFormField(
                    controller: bioController,
                    title: AppKeywords.bio,
                    numOFLines: 4,
                    keyboardType: TextInputType.text,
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
                      AppKeywords.hintForBio,
                      style: AppTextStyles.text14w400.copyWith(
                        color: AppColors.darkTextMuted,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  // Skills
                  Text(
                    AppKeywords.skills,
                    style: AppTextStyles.text13w500.copyWith(
                      fontSize: 13.sp,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(12),
                    height: 300.h,
                    decoration: BoxDecoration(
                      color: AppColors.darkSurface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.darkTextMuted),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemBuilder: (_, index) => Material(
                        color: Colors.transparent,
                        child: CheckboxListTile(
                          value: (state.skills ?? []).contains(
                            skillsList[index],
                          ),
                          title: Text(skillsList[index]),
                          checkboxShape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(
                              8,
                            ),
                          ),
                          checkboxScaleFactor: 1.2,
                          activeColor: AppColors.primary,
                          checkColor: AppColors.white,
                          side: BorderSide(
                            color: AppColors.darkTextMuted,
                            width: 1,
                          ),
                          controlAffinity:
                          ListTileControlAffinity.leading,
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          onChanged: (value) {
                            if (value!) {
                              context.read<RegisterCubit>().doAction(
                                AddToSkills(skillsList[index]),
                              );
                            } else {
                              context.read<RegisterCubit>().doAction(
                                RemoveFromSkills(skillsList[index]),
                              );
                            }
                          },
                        ),
                      ),
                      itemCount: skillsList.length,
                    ),
                  ),
                  // Experience
                  Text(
                    AppKeywords.experience,
                    style: AppTextStyles.text13w500.copyWith(
                      fontSize: 13.sp,
                    ),
                  ),
                  RadioGroup<ExperienceLevel>(
                    onChanged: (ExperienceLevel? value) {
                      if (value != null) {
                        context.read<RegisterCubit>().doAction(
                          SelectExperienceLevel(value),
                        );
                      }
                    },
                    groupValue: state.selectedLevel,
                    child: Row(
                      children: ExperienceLevel.values.map((level) {
                        return Expanded(
                          child: Material(
                            color: Colors.transparent,
                            child: RadioListTile<ExperienceLevel>(
                              value: level,
                              horizontalTitleGap: 0,
                              title: Text(
                                switch (level) {
                                  ExperienceLevel.junior =>
                                  AppKeywords.junior,
                                  ExperienceLevel.midLevel =>
                                  AppKeywords.midLevel,
                                  ExperienceLevel.senior =>
                                  AppKeywords.senior,
                                },
                                textAlign: TextAlign.start,
                                style: AppTextStyles.text12w400,
                              ),
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  // Add Links
                  Text(
                    AppKeywords.links,
                    style: AppTextStyles.text13w500.copyWith(
                      fontSize: 13.sp,
                    ),
                  ),
                  if (state.linksOfContributor != null &&
                      state.linksOfContributor!.isNotEmpty)
                    Column(
                      children: state.linksOfContributor!.entries
                          .map(
                            (entry) => Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                "${entry.key}:",
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 6,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ),
                                  color: AppColors.darkSurface,
                                ),
                                child: Text(
                                  entry.value,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.text12w400
                                      .copyWith(fontSize: 12.sp),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                context.read<RegisterCubit>().doAction(
                                  RemoveFromLinksList(
                                    entry.key,
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.delete_outline,
                                color: AppColors.error,
                              ),
                            ),
                          ],
                        ),
                      )
                          .toList(),
                    ).horizontalPadding(8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                title: Text("Add New Link"),
                                content: Form(
                                  key: dialogKey,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CustomTextFormField(
                                        controller: linkNameController,
                                        title: AppKeywords.linkName,
                                        keyboardType: TextInputType.text,
                                        validator: (value) {
                                          return DataValidation.linkNameValidation(
                                            value!,
                                          );
                                        },
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.darkTextMuted,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.darkTextMuted,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.error,
                                          ),
                                        ),
                                        hint: Text(
                                          AppKeywords.hintForLinkName,
                                          style: AppTextStyles.text14w400
                                              .copyWith(
                                            color:
                                            AppColors.darkTextMuted,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      CustomTextFormField(
                                        controller: linkController,
                                        title: AppKeywords.link,
                                        keyboardType: TextInputType.text,
                                        validator: (value) {
                                          return DataValidation.linkValidation(
                                            value!,
                                          );
                                        },
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.darkTextMuted,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.darkTextMuted,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.error,
                                          ),
                                        ),
                                        hint: Text(
                                          AppKeywords.hintForLink,
                                          style: AppTextStyles.text14w400
                                              .copyWith(
                                            color:
                                            AppColors.darkTextMuted,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton(
                                          onPressed: (){
                                            if(dialogKey.currentState!.validate())
                                            {
                                              context.read<RegisterCubit>().doAction(
                                                AddToLinksList(
                                                  context,
                                                  linkName: linkNameController.text,
                                                  link: linkController.text,
                                                ),
                                              );
                                              linkNameController.clear();
                                              linkController.clear();
                                              Navigator.pop(context);
                                            }
                                          },
                                          style: FilledButton.styleFrom(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadiusGeometry.circular(
                                                12,
                                              ),
                                            ),
                                          ),
                                          child: Text(AppKeywords.add),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            });
                      },
                      child: Text(AppKeywords.addLink),
                    ),
                  ),
                  // working hours per day
                  Row(
                    children: [
                      Text(
                        AppKeywords.workingHoursPerDay,
                        style: AppTextStyles.text13w500.copyWith(
                          fontSize: 13.sp,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "${state.workingHoursPerDay} ${AppKeywords.hoursPerDay}",
                        style: AppTextStyles.text13w500.copyWith(
                          fontSize: 13.sp,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: state.workingHoursPerDay.toDouble(),
                    min: 1,
                    max: 12,
                    onChanged: (value) {
                      context.read<RegisterCubit>().doAction(ChangeWorkingHoursPerDay(value.toInt()));
                    },
                    divisions: 11,
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.darkTextMuted,
                    thumbColor: AppColors.primary,
                    label: "${state.workingHoursPerDay} ${AppKeywords.hoursPerDay}",
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          ContributorModel contributor = ContributorModel(
                            id: '',
                            name: state.name!,
                            title: titleController.text,
                            email: state.email!,
                            bio: bioController.text,
                            skills: state.skills ?? [],
                            experienceLevel: state.selectedLevel ?? ExperienceLevel.junior,
                            availableHours: state.workingHoursPerDay,
                            portfolioLinks: state.linksOfContributor ?? {},
                          );
                          context.read<RegisterCubit>().doAction(SetContributorData(contributor: contributor,));
                        }
                      },
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: Text(
                        AppKeywords.register,
                        style: AppTextStyles.text14w400.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    bioController.dispose();
    cvController.dispose();
    linkNameController.dispose();
    linkController.dispose();
    super.dispose();
  }
}

// هنضيف زرار skip لو مش محتاج يسجل بياناته