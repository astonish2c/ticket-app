import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_colors.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class AppButtonStyle {
  static ElevatedButtonThemeData elevatedButtonThemeData = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      textStyle: AppTextStyle.headLineStyle3.copyWith(color: Colors.white),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
