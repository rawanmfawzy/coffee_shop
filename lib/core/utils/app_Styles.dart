import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract class AppStyles {
  static final TextStyleCazy_Cup =  GoogleFonts.poppins(
    textStyle: TextStyle(
    fontSize: 42.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.beige,
    letterSpacing: 1.5,
  ),
  );
  static final TextStylecaption=GoogleFonts.cairo(
    textStyle: TextStyle(
    fontSize: 18.sp,
    color: AppColors.captioncolor,
  ),
  );
  static final TextStylecaption2=GoogleFonts.cairo(
    textStyle: TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.caption2,
  ),
  ); //Find the best coffee for you
  static final textStylebuttom=GoogleFonts.pacifico(
    textStyle: TextStyle(
      fontSize: 20.sp,
      color: Colors.white,
      fontWeight: FontWeight.w600,
      letterSpacing: 2.w,
    ),
  );
  static final textStylesearchhintText= GoogleFonts.cairo(
    textStyle: TextStyle(
    color: Colors.grey,
    fontSize: 14.sp,
  ),
  );
  static final textStylenamedetails= GoogleFonts.cairo(
    textStyle: TextStyle(
      fontWeight:
      FontWeight.bold,
      fontSize: 10.sp,
  ),
  );
  static final textStylenamedetails2= GoogleFonts.cairo(
    textStyle: TextStyle(
        fontWeight:
        FontWeight.bold,
        fontSize: 24.sp,
      color: AppColors.brown,
    ),
  );
  static final textStylefin = GoogleFonts.pacifico(
    textStyle: TextStyle(
      fontSize: 30.sp,
      color: Colors.white,
      fontWeight: FontWeight.w600,
      letterSpacing: 2.w,
    ),
  );


}