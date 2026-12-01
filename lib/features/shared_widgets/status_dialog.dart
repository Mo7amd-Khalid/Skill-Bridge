
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skill_bridge/core/theme/app_text_styles.dart';

class StatusDialog extends StatefulWidget {
  final String title;
  final String message;
  final String buttonTitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onPressed;
  final bool? showCheckIcon;

  const StatusDialog({
    super.key,
    required this.title,
    required this.message,
    required this.buttonTitle,
    required this.icon,
    required this.color,
    this.onPressed,
    this.showCheckIcon
  });

  @override
  State<StatusDialog> createState() => _StatusDialogState();
}

class _StatusDialogState extends State<StatusDialog>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if(widget.showCheckIcon ?? true)
              ScaleTransition(
              scale: _scaleAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  width: 80.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: widget.color.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    widget.icon,
                    color: widget.color,
                    size: 45.r,
                  ),
                ),
              ),
            ),

            20.verticalSpace,

            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: AppTextStyles.text18w600.copyWith(fontSize: 18.sp),
            ),

            10.verticalSpace,

            Text(
              widget.message,
              textAlign: TextAlign.center,
              style: AppTextStyles.text14w400.copyWith(fontSize: 14.sp),
            ),

            24.verticalSpace,

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.color,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  widget.onPressed?.call();
                },
                child: Text(widget.buttonTitle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
