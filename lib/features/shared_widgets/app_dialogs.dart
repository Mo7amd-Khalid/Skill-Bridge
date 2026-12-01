import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skill_bridge/core/theme/app_text_styles.dart';
import 'package:skill_bridge/features/shared_widgets/status_dialog.dart';

import '../../core/const/keywords.dart';

class AppDialogs{

  static Future<void> loadingDialog({
    required BuildContext context,
    required String loadingMessage,
    bool dismissable = true,
  })async{
    showDialog(
        context: context,
        barrierDismissible: dismissable,
        builder: (context) {

      if(Platform.isAndroid)
        {
          return PopScope(
            canPop: false,
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 28.w,
                      height: 28.h,
                      child: CircularProgressIndicator(
                        strokeWidth: 3.w,
                      ),
                    ),
                    20.horizontalSpace,
                    Flexible(
                      child: Text(
                        loadingMessage,
                        style: AppTextStyles.text12w400.copyWith(fontSize: 12.sp),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      else
        {
          return PopScope(
            canPop: false,
            child: CupertinoAlertDialog(
              content: Row(
                children: [
                  CupertinoActivityIndicator(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  SizedBox(width: 8,),
                  Text(loadingMessage),
                ],
              ),
            ),
          );
        }

    },
    );
  }


  static Future<void> successDialog({
    required BuildContext context,
    required String title,
    required String message,
    String buttonTitle = AppKeywords.continueWord,
    Color color = Colors.green,
    void Function()? onPressed,
    bool dismissible = false,
    bool showCheckIcon = true,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: dismissible,
      builder: (context) => PopScope(
        canPop: dismissible,
        child: StatusDialog(
          title: title,
          message: message,
          buttonTitle: buttonTitle,
          icon: Icons.check_rounded,
          color: color,
          onPressed: onPressed,
          showCheckIcon: showCheckIcon,
        ),
      ),
    );
  }

  static Future<void> errorDialog({
    required BuildContext context,
    required String title,
    required String message,
    String buttonTitle = AppKeywords.tryAgain,
    void Function()? onPressed,
    bool dismissible = false,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: dismissible,
      builder: (context) => PopScope(
        canPop: dismissible,
        child: StatusDialog(
          title: title,
          message: message,
          buttonTitle: buttonTitle,
          icon: Icons.close_rounded,
          color: Colors.red,
          onPressed: onPressed,
        ),
      ),
    );
  }


}