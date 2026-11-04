import 'package:flutter/material.dart';

import 'app_colors.dart';

class FontsFamily {
  static String googleSans = 'GoogleSans';
  static String roboto = 'Roboto';
  static String poppins = 'Poppins';
}

class AppTextStyles {
  static TextStyle categoryStyle = TextStyle(
    fontSize: 10,
    height: 1.2,
    fontFamily: FontsFamily.googleSans,
    fontWeight: FontWeight.w300,
    letterSpacing: 0.06,
  );

  static TextStyle autumnBannerStyle = TextStyle(
    color: Colors.white,
    fontSize: 22,
    fontFamily: FontsFamily.googleSans,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  static TextStyle showAllStyle = TextStyle(
    fontSize: 13,
    letterSpacing: -0.13,
    fontFamily: FontsFamily.googleSans,
    fontWeight: FontWeight.w400,
    color: Color(0xFF9B9B9B),
  );

  static TextStyle sectionTitleStyle = TextStyle(
    fontSize: 20,
    fontFamily: FontsFamily.googleSans,
    fontWeight: FontWeight.w700,
  );

  static TextStyle productNameStyle = TextStyle(
    fontSize: 12,
    fontFamily: FontsFamily.googleSans,
    letterSpacing: -0.06,
    fontWeight: FontWeight.w500,
  );

  static TextStyle productPriceStyle = TextStyle(
    fontSize: 16,
    fontFamily: FontsFamily.googleSans,
    height: 1.41,
    fontWeight: FontWeight.w700,
  );

  static TextStyle reviewsFooterStyle = TextStyle(
    fontSize: 11,
    height: 1.545,
    fontFamily: FontsFamily.googleSans,
    fontWeight: FontWeight.w400,
    color: Color(0xFF8A8A8F),
  );

  static TextStyle colorSizeStyle = TextStyle(
      fontSize: 14,
      height: 1.429,
      fontFamily: FontsFamily.googleSans,
      fontWeight: FontWeight.w400,
      color: AppColors.partyBannerTextColor
  );

  static TextStyle ratingNrStyle = TextStyle(
    fontSize: 40,
    fontFamily: FontsFamily.googleSans,
    height: 1.125,
    fontWeight: FontWeight.w700,
  );

  static TextStyle ratingOutOfStyle = TextStyle(
    fontSize: 11,
    fontFamily: FontsFamily.poppins,
    fontWeight: FontWeight.w400,
    color: AppColors.ratingGray,
  );
}
