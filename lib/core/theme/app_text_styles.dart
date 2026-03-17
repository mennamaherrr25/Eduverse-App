import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  static TextStyle s18w500() {
    return TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    );
  }

  static TextStyle s30Bold() {
    return TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: AppColors.limeColor,
    );
  }

  static TextStyle s14w600() {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Colors.black,
    );
  }

  static TextStyle s16w400gr() {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.lightGreyColor,
      fontStyle: FontStyle.normal,
    );
  }

  //Titles//
  static TextStyle s20bold() {
    return TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    );
  }

  static TextStyle s16w500() {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Colors.red,
    );
  }

  static TextStyle s18w600() {
    return TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Colors.black,
    );
  }

  static TextStyle s18bold() {
    return TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
  }

  //Course Videos View

  static TextStyle s16boldrg() {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Colors.black,
      fontStyle: FontStyle.normal,
    );
  }
   static TextStyle s12rg() {
    return TextStyle(
      fontSize: 12,
     // fontWeight: FontWeight.bold,
      color:AppColors.lightGreyColor,
      fontStyle: FontStyle.normal,
    );
  }
}
