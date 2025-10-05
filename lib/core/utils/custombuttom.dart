import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_Styles.dart';
import 'app_colors.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    required this.text,
    required this.onPressed,
    required this.width,
    required this.height,
    this.backgroundColor,
    this.textColor,
  });

  final String text;
  final double width;
  final double height;
  final void Function()? onPressed;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.beige,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: AppStyles.textStylebuttom.copyWith(
            color: textColor ?? AppColors.brown,
          ),
        ),
      ),
    );
  }
}
